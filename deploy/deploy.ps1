param(
    [string]$Password = $env:FTP_PASS
)

$ErrorActionPreference = "Stop"
if (-not $Password) { throw "FTP şifresi gerekli: -Password '...' veya FTP_PASS ortam değişkeni." }

$settingsFile = Join-Path $PSScriptRoot "deploy.local.json"
if (-not (Test-Path $settingsFile)) {
    throw "deploy\deploy.local.json bulunamadı. deploy.local.example.json dosyasını kopyalayıp sunucu bilgilerini girin."
}
$settings = [IO.File]::ReadAllText($settingsFile, [Text.Encoding]::UTF8) | ConvertFrom-Json
$User = $settings.User
$FtpHost = $settings.FtpHost
$SitePath = $settings.SitePath
$SiteUrl = $settings.SiteUrl

$project = Join-Path $PSScriptRoot "..\MyAcdemy_Portfolio\MyAcdemy_Portfolio.csproj"
$out = Join-Path $env:TEMP "portfolio-publish"
$work = Join-Path $env:TEMP "portfolio-deploy"
if (Test-Path $out) { Remove-Item $out -Recurse -Force }
New-Item -ItemType Directory -Force $work | Out-Null

Write-Host "1/5 Derleniyor (win-x86, self-contained)..."
& dotnet publish $project -c Release -r win-x86 --self-contained true -o $out -nologo -v:q -nodeReuse:false | Out-Null
if ($LASTEXITCODE -ne 0) { throw "Derleme başarısız." }

$esc = { param($s) $s.Replace('\', '\\').Replace('"', '\"') }
$base = "ftp://$FtpHost/$SitePath"
$auth = Join-Path $work "auth.cfg"
$utf8 = New-Object System.Text.UTF8Encoding($false)
[IO.File]::WriteAllText($auth, "user = `"$(& $esc "${User}:$Password")`"`n", $utf8)

try {
    Write-Host "2/5 Site bakım moduna alınıyor (app_offline.htm)..."
    $offline = Join-Path $work "app_offline.htm"
    [IO.File]::WriteAllText($offline, "<!DOCTYPE html><html><body><h3>Site güncelleniyor, lütfen birkaç saniye sonra tekrar deneyin.</h3></body></html>", $utf8)
    & curl.exe -s -S --ftp-pasv -K $auth -T $offline "$base/app_offline.htm"
    if ($LASTEXITCODE -ne 0) { throw "FTP bağlantısı/girişi başarısız (curl $LASTEXITCODE)." }
    Start-Sleep -Seconds 5

    Write-Host "3/5 Dosyalar yükleniyor..."
    $files = Get-ChildItem $out -Recurse -File | Where-Object { $_.Name -ne "appsettings.Development.json" }
    $cfg = New-Object System.Text.StringBuilder
    foreach ($f in $files) {
        $rel = $f.FullName.Substring($out.Length).TrimStart('\').Replace('\', '/')
        $relUrl = ($rel.Split('/') | ForEach-Object { [Uri]::EscapeDataString($_) }) -join '/'
        [void]$cfg.AppendLine("upload-file = `"$(& $esc $rel)`"")
        [void]$cfg.AppendLine("url = `"$base/$relUrl`"")
    }
    $list = Join-Path $work "files.cfg"
    [IO.File]::WriteAllText($list, $cfg.ToString(), $utf8)
    Push-Location $out
    try { & curl.exe -s -S --ftp-pasv --ftp-create-dirs --retry 3 -K $auth -K $list } finally { Pop-Location }
    if ($LASTEXITCODE -ne 0) { throw "Yükleme sırasında hata (curl $LASTEXITCODE). Site bakım modunda kaldı; betiği tekrar çalıştırın." }
    Write-Host "    $($files.Count) dosya yüklendi."

    Write-Host "4/5 Bakım modu kaldırılıyor..."
    & curl.exe -s -S --ftp-pasv -K $auth -Q "-DELE app_offline.htm" --list-only -o NUL "$base/"
    if ($LASTEXITCODE -ne 0) { throw "app_offline.htm silinemedi (curl $LASTEXITCODE)." }
}
finally {
    Remove-Item $auth -Force -ErrorAction SilentlyContinue
}

Write-Host "5/5 Site kontrol ediliyor..."
Start-Sleep -Seconds 3
foreach ($p in @("/", "/Admin/Account/Login")) {
    $code = & curl.exe -s -o NUL -w "%{http_code}" --max-time 60 "$SiteUrl$p"
    Write-Host "    $p -> $code"
}
Write-Host "Tamamlandı."
