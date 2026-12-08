using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace MyAcdemy_Portfolio.Migrations
{
    /// <summary>
    /// Yayına alınacak sitenin başlangıç içeriği (hakkımda, deneyim, eğitim, yetenekler,
    /// sertifikalar, GitHub projeleri, sosyal medya, iletişim ve site ayarları).
    /// Her tablo yalnızca boşsa doldurulur; panelden yapılan değişikliklerin üzerine yazılmaz.
    /// </summary>
    public partial class SeedPortfolioContent : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            // ---------- Hakkımda ----------
            migrationBuilder.Sql(@"
IF NOT EXISTS (SELECT 1 FROM Abouts)
INSERT INTO Abouts (NameSurname, JobTitle, Location, Expert, Email, Description, OpentoWork) VALUES
(N'Özgür Nuri VURAL', N'Yazılım Mühendisi', N'İstanbul, Türkiye', N'.NET & Full Stack Web Geliştirme', N'ozgurnurivural@hotmail.com',
 N'Merhaba, ben Özgür Nuri VURAL. İstanbul Aydın Üniversitesi Yazılım Mühendisliği bölümünden 2025 yılında mezun oldum. C# ve .NET ekosisteminde, özellikle ASP.NET MVC, Entity Framework ve SQL Server ile web uygulamaları geliştiriyorum. Gem Bilişim''de yazılım mühendisi olarak e-ticaret sistemlerinde ürün, stok, fiyat ve sipariş senkronizasyonu üzerinde çalıştım; pazaryeri entegrasyonlarını REST API''ler üzerinden geliştirdim ve SAP entegrasyon süreçlerinde yer aldım. Stajlarımda .NET MVC ile web geliştirme ve SQL Server tabanlı veri işlemleri üzerine deneyim kazandım. Şu anda Can Meşrubat''ta Muhasebe ve Operasyon Sorumlusu olarak Logo Netsis üzerinde veri girişi, muhasebe ve lojistik süreçlerini yürütüyorum. Bu deneyim, iş süreçlerini yazılımın gözünden görmemi sağlıyor. Hedefim, yazılım geliştirme alanında sürdürülebilir ve kullanıcıya değer katan çözümler üreten bir ekipte yer almak.',
 1);
");

            // ---------- Ana sayfa giriş (Hero) ----------
            migrationBuilder.Sql(@"
IF NOT EXISTS (SELECT 1 FROM HeroSections)
INSERT INTO HeroSections (Title, SubTitle, Description, ImageUrl, TypingTexts, Card1Title, Card1SubTitle, Card2Title, Card2SubTitle) VALUES
(N'Özgür Nuri VURAL', N'Yazılım Mühendisi',
 N'2025 yılında İstanbul Aydın Üniversitesi Yazılım Mühendisliği bölümünden mezun oldum. Java ve .NET teknolojileriyle masaüstü ve web tabanlı uygulamalar geliştiriyorum. Profesyonel deneyimimde e-ticaret sistemleri ve pazaryeri entegrasyonlarında ürün, stok, fiyat ve sipariş süreçleri üzerinde çalıştım; REST API tabanlı servislerle sistemler arası veri senkronizasyonu sağladım. SAP sistemleriyle veri entegrasyonu ve SQL Server tabanlı backend geliştirme konularında deneyim kazandım. Problem çözmeye, sürekli öğrenmeye ve iş süreçlerini yazılımla iyileştirmeye odaklanıyorum.',
 N'/images/profile.jpg',
 N'Modern Web Uygulamaları Geliştiriyorum.' + CHAR(10) + N'Yazılımla Problemlere Çözüm Üretiyorum.' + CHAR(10) + N'Kullanıcı Odaklı Deneyimler Tasarlıyorum.' + CHAR(10) + N'Yeni Teknolojilerle Geleceği İnşa Ediyorum.',
 N'Clean Code', N'C# & ASP.NET Core', N'Software Engineer', N'Full Stack Developer');

-- Profil fotoğrafı eski siteye (ozgurnurivural.com) bağlıydı; artık sitenin kendi dosyası kullanılıyor.
UPDATE HeroSections SET ImageUrl = N'/images/profile.jpg'
WHERE ImageUrl = N'https://ozgurnurivural.com/1756255658234.jpg';
");

            // ---------- İletişim ----------
            migrationBuilder.Sql(@"
IF NOT EXISTS (SELECT 1 FROM Contacts)
INSERT INTO Contacts (Description, Email, Linkedin, Location, Github, SubDescription) VALUES
(N'Yazılım mühendisi olarak .NET ve Java ekosisteminde web uygulamaları, ERP entegrasyonları ve iş süreçlerini otomatikleştiren araçlar geliştiriyorum.',
 N'ozgurnurivural@hotmail.com', N'https://www.linkedin.com/in/ozgurnurivural/', N'İstanbul, Türkiye', N'https://github.com/sw0rdv',
 N'Projeler, iş birlikleri veya bir fikriniz için bana her zaman ulaşabilirsiniz.');
");

            // ---------- Sosyal medya ----------
            migrationBuilder.Sql(@"
IF NOT EXISTS (SELECT 1 FROM SocialMedias)
INSERT INTO SocialMedias (PlatformName, Url, IconClass, DisplayOrder, IsActive) VALUES
(N'GitHub',   N'https://github.com/sw0rdv',                     N'bi-github',   1, 1),
(N'LinkedIn', N'https://www.linkedin.com/in/ozgurnurivural/',  N'bi-linkedin', 2, 1);
");

            // ---------- Deneyim ----------
            migrationBuilder.Sql(@"
IF NOT EXISTS (SELECT 1 FROM Experiences)
INSERT INTO Experiences (Title, CompanyName, Description, SideTitle, Duration, StartYear, WorkType, IsActive) VALUES
(N'Yazılım Stajyeri', N'AIFTeam Yazılım',
 N'SQL Server üzerinde veri işlemleri yaptım ve SAP entegrasyon çalışmalarına destek verdim. Kurumsal sistemler arasında veri akışının nasıl kurulduğunu uygulamalı olarak öğrendim.',
 N'SQL Server, SAP', N'Tem 2024 – Eyl 2024', 2024, N'Staj', 1),
(N'Yazılım Stajyeri', N'DonanımHaber Yazılım',
 N'.NET MVC ile web uygulaması geliştirme süreçlerinde yer aldım; controller–view yapısı, veri işlemleri ve sayfa geliştirme üzerine deneyim kazandım.',
 N'.NET MVC, C#', N'Kas 2024 – Ara 2024', 2024, N'Staj', 1),
(N'Software Engineer', N'Gem Bilişim',
 N'SAP entegrasyon süreçlerinde yer aldım. E-ticaret sistemlerinde ürün, stok, fiyat ve sipariş senkronizasyonu üzerinde çalıştım; pazaryeri entegrasyonlarını REST API''ler üzerinden geliştirdim.',
 N'SAP, C#, .NET, REST API, SQL Server', N'Ara 2025 – May 2026', 2025, N'Tam Zamanlı', 1),
(N'Muhasebe ve Operasyon Sorumlusu', N'Can Meşrubat',
 N'Logo Netsis üzerinde veri girişi, cari ve stok kayıtlarının takibi, muhasebe işlemleri ve günlük sevkiyat/lojistik süreçlerinin koordinasyonunu yürütüyorum. E-Flow tahsilat süreçlerinin takibi ve dağıtım planlamasına destek veriyorum.',
 N'Logo Netsis, E-Flow, Excel', N'Tem 2026 – Günümüz', 2026, N'Tam Zamanlı', 1);
");

            // ---------- Eğitim ----------
            migrationBuilder.Sql(@"
IF NOT EXISTS (SELECT 1 FROM Educations)
INSERT INTO Educations (Title, SubTitle, Description, Duration, StartYear, IsActive) VALUES
(N'Işık Üniversitesi', N'Yazılım Mühendisliği — Hazırlık ve 1. Sınıf',
 N'İngilizce hazırlık eğitimimi tamamladıktan sonra yazılım mühendisliğinin temel derslerini aldım. Programlamaya giriş ve matematik dersleriyle algoritmik düşünme temellerimi bu dönemde oluşturdum.',
 N'2019 – 2021', 2019, 1),
(N'İstanbul Aydın Üniversitesi', N'Yazılım Mühendisliği — Lisans',
 N'Nesne yönelimli programlama, veri yapıları ve algoritmalar, veritabanı yönetim sistemleri, yazılım mühendisliği ve web programlama alanlarında eğitim aldım. C#, .NET ve SQL Server ile projeler geliştirerek yazılım geliştirme altyapımı güçlendirdim.',
 N'2021 – 2025', 2021, 1);
");

            // ---------- Yetenekler ----------
            // Not: CaseRequirements migration'ı yetenekleri zaten ekler; bu blok yalnızca tablo boşsa çalışır.
            // Go / Redis / Docker, AdminUserAutoCvRemoveSkillLevel migration'ında isme göre eklenir.
            migrationBuilder.Sql(@"
IF NOT EXISTS (SELECT 1 FROM Skills)
INSERT INTO Skills (SkillName, SkillCategory, Percentage, IsActive) VALUES
(N'C#',                    N'Backend Development',   85, 1),
(N'ASP.NET Core MVC',      N'Backend Development',   80, 1),
(N'Entity Framework Core', N'Backend Development',   75, 1),
(N'Java',                  N'Backend Development',   70, 1),
(N'Go (gRPC)',             N'Backend Development',   55, 1),
(N'HTML5 / CSS3',          N'Frontend Development',  85, 1),
(N'JavaScript',            N'Frontend Development',  70, 1),
(N'Bootstrap 5',           N'Frontend Development',  80, 1),
(N'MS SQL Server',         N'Database Technologies', 80, 1),
(N'PostgreSQL',            N'Database Technologies', 60, 1),
(N'Redis / DynamoDB',      N'Database Technologies', 50, 1),
(N'Git & GitHub',          N'Tools & Practices',     80, 1),
(N'Postman / Swagger',     N'Tools & Practices',     75, 1),
(N'Docker',                N'Tools & Practices',     55, 1);
");

            // ---------- Sertifikalar ----------
            migrationBuilder.Sql(@"
IF NOT EXISTS (SELECT 1 FROM Certificates)
INSERT INTO Certificates (Title, Issuer, Year, CertificateUrl) VALUES
(N'Uygulamalı Girişimcilik Eğitimi',   N'KOSGEB',  N'2025', NULL),
(N'TEOL B2 İngilizce Yeterlilik',      N'TEOL',    N'2023', NULL),
(N'Eaquals C1 İngilizce Sertifikası',  N'Eaquals', N'2020', NULL),
(N'C# ile Programlama Eğitimi',        N'Udemy',   N'2024', NULL),
(N'SQL ve Veritabanı Yönetimi',        N'Udemy',   N'2024', NULL);
");

            // ---------- Proje kategorileri ----------
            migrationBuilder.Sql(@"
IF NOT EXISTS (SELECT 1 FROM Categories)
INSERT INTO Categories (CategoryName) VALUES
(N'ASP.NET Core MVC'),
(N'ASP.NET MVC 5'),
(N'Go & Mikroservis');
");

            // ---------- Projeler (GitHub: github.com/sw0rdv) ----------
            // Site projeleri ProjectID'ye göre azalan sırada gösterdiği için en yeni proje en son eklenir.
            migrationBuilder.Sql(@"
IF NOT EXISTS (SELECT 1 FROM Projects)
BEGIN
    DECLARE @core INT = (SELECT TOP 1 CategoryID FROM Categories WHERE CategoryName = N'ASP.NET Core MVC' ORDER BY CategoryID);
    DECLARE @mvc5 INT = (SELECT TOP 1 CategoryID FROM Categories WHERE CategoryName = N'ASP.NET MVC 5'    ORDER BY CategoryID);
    DECLARE @go   INT = (SELECT TOP 1 CategoryID FROM Categories WHERE CategoryName = N'Go & Mikroservis' ORDER BY CategoryID);
    DECLARE @any  INT = (SELECT MIN(CategoryID) FROM Categories);

    INSERT INTO Projects (ProjectName, ProjectDescription, ProjectUrl, GithubUrl, ProjectImageUrl, IsActive, CategoryID) VALUES
    (N'TravelTrip — Seyahat Blogu',
     N'ASP.NET MVC 5, Entity Framework ve SQL Server ile geliştirilmiş seyahat blogu. Blog listeleme ve detay sayfaları, ziyaretçi yorumları, hakkımızda ve iletişim bölümleri ile giriş korumalı admin panelinden blog ekleme/güncelleme ve yorum yönetimi içerir.',
     NULL, N'https://github.com/sw0rdv/TravelTripProject', N'/images/projects/traveltrip.png', 1, COALESCE(@mvc5, @any)),

    (N'Good Swipe Platform',
     N'Go ile yazılmış gRPC tabanlı oyun backend servisi. Kullanıcı oluşturma, seviye/coin ilerlemesi, günlük turnuvalar, ödül toplama ile global ve turnuva grubu liderlik tabloları sunar. Veriler DynamoDB''de, liderlik tabloları Redis sorted set''lerinde tutulur; tüm sistem Docker Compose ile tek komutla ayağa kalkar.',
     NULL, N'https://github.com/sw0rdv/good-swipe-platform', N'/images/projects/goodswipe.png', 1, COALESCE(@go, @any)),

    (N'MvcCv — Dinamik CV & Portfolyo',
     N'ASP.NET MVC 5, Entity Framework ve SQL Server ile geliştirilmiş, admin panelli kişisel CV ve portfolyo uygulaması. Hakkımda, deneyim, eğitim, yetenek, hobi, sertifika ve proje bölümleri ile iletişim mesajları panelden dinamik olarak yönetilir.',
     NULL, N'https://github.com/sw0rdv/MvcCv', N'/images/projects/mvccv.png', 1, COALESCE(@mvc5, @any)),

    (N'My Portfolio Project',
     N'.NET 9, ASP.NET Core MVC ve EF Core 9 ile geliştirilmiş dinamik portfolyo ve yönetim paneli. Projeler, yetenekler, deneyimler ve iletişim bilgileri veritabanından yönetilir; gelen mesaj takibi, dashboard istatistikleri ve CV oluşturma/indirme özellikleri içerir.',
     NULL, N'https://github.com/sw0rdv/MyPortolioProject', N'/images/projects/myportfolio.png', 1, COALESCE(@core, @any)),

    (N'MyAcademy Portfolio',
     N'Şu an incelediğiniz site. ASP.NET Core MVC, EF Core (Code First) ve SQL Server ile geliştirildi; tüm içerik /Admin panelinden yönetilir. Kategoriye göre filtrelenen proje vitrini, CV yükleme/indirme, sosyal medya yönetimi, okundu/okunmadı takipli iletişim mesajları ve istatistik dashboard''u içerir.',
     NULL, N'https://github.com/sw0rdv/MyAcdemy_Portfolio', NULL, 1, COALESCE(@core, @any));
END
");

            // ---------- Site ayarları ----------
            migrationBuilder.Sql(@"
IF NOT EXISTS (SELECT 1 FROM Settings)
INSERT INTO Settings (SiteTitle, MetaDescription, CvFilePath, CvUpdatedDate) VALUES
(N'Özgür Nuri VURAL | Portfolyo',
 N'Özgür Nuri VURAL — İstanbul''da .NET ve full stack web geliştirme yapan yazılım mühendisi. Projeler, deneyimler, sertifikalar ve iletişim.',
 NULL, NULL);

UPDATE Settings
SET MetaDescription = N'Özgür Nuri VURAL — İstanbul''da .NET ve full stack web geliştirme yapan yazılım mühendisi. Projeler, deneyimler, sertifikalar ve iletişim.'
WHERE MetaDescription IS NULL OR MetaDescription = N'';
");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            // Yalnızca bu migration'ın eklediği projeler ve kategoriler geri alınır;
            // diğer tablolar panelden düzenlenmiş olabileceği için dokunulmaz.
            migrationBuilder.Sql(@"
DELETE FROM Projects WHERE GithubUrl IN (
    N'https://github.com/sw0rdv/TravelTripProject',
    N'https://github.com/sw0rdv/good-swipe-platform',
    N'https://github.com/sw0rdv/MvcCv',
    N'https://github.com/sw0rdv/MyPortolioProject',
    N'https://github.com/sw0rdv/MyAcdemy_Portfolio');

DELETE FROM Categories
WHERE CategoryName IN (N'ASP.NET Core MVC', N'ASP.NET MVC 5', N'Go & Mikroservis')
  AND NOT EXISTS (SELECT 1 FROM Projects p WHERE p.CategoryID = Categories.CategoryID);
");
        }
    }
}
