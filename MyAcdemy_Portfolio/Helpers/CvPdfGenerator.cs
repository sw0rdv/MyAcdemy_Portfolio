using Microsoft.EntityFrameworkCore;
using MyAcdemy_Portfolio.Context;
using QuestPDF.Fluent;
using QuestPDF.Helpers;
using QuestPDF.Infrastructure;

namespace MyAcdemy_Portfolio.Helpers
{
    /// <summary>
    /// "CV İndir" butonu için PDF'i her istekte veritabanındaki güncel bilgilerden üretir.
    /// Yönetim panelinde yapılan her ekleme/silme/pasife alma bir sonraki indirmede CV'ye yansır.
    /// </summary>
    public class CvPdfGenerator
    {
        private const string Blue = "#1D4ED8";
        private const string Red = "#DC2626";
        private const string Navy = "#0F1E3D";
        private const string Muted = "#5B6577";
        private const string Line = "#DCE3F0";

        private readonly PortfolioContext _context;
        private readonly IWebHostEnvironment _env;

        public CvPdfGenerator(PortfolioContext context, IWebHostEnvironment env)
        {
            _context = context;
            _env = env;
        }

        public (byte[] Pdf, string FileName) Generate()
        {
            var about = _context.Abouts.AsNoTracking().FirstOrDefault();
            var hero = _context.HeroSections.AsNoTracking().FirstOrDefault();
            var contact = _context.Contacts.AsNoTracking().FirstOrDefault();
            var socials = _context.SocialMedias.AsNoTracking().Where(x => x.IsActive).OrderBy(x => x.DisplayOrder).ToList();
            var experiences = _context.Experiences.AsNoTracking().Where(x => x.IsActive)
                .OrderByDescending(x => x.StartYear).ThenByDescending(x => x.ExperienceID).ToList();
            var educations = _context.Educations.AsNoTracking().Where(x => x.IsActive)
                .OrderByDescending(x => x.StartYear).ToList();
            var skillGroups = _context.Skills.AsNoTracking().Where(x => x.IsActive)
                .OrderBy(x => x.SkillID).ToList()
                .GroupBy(x => x.SkillCategory).ToList();
            var projects = _context.Projects.AsNoTracking().Include(x => x.Category).Where(x => x.IsActive)
                .OrderByDescending(x => x.ProjectID).ToList();
            var certificates = _context.Certificates.AsNoTracking()
                .OrderByDescending(x => x.Year).ThenBy(x => x.CertificateID).ToList();

            var name = about?.NameSurname ?? hero?.Title ?? "CV";
            var title = about?.JobTitle ?? hero?.SubTitle;
            var summary = about?.Description ?? hero?.Description;
            var email = about?.Email ?? contact?.Email;
            var location = about?.Location ?? contact?.Location;
            var photo = LoadLocalImage(hero?.ImageUrl);

            var links = socials.Select(s => (s.PlatformName, s.Url)).ToList();
            if (links.Count == 0)
            {
                if (!string.IsNullOrEmpty(contact?.Linkedin)) links.Add(("LinkedIn", contact.Linkedin));
                if (!string.IsNullOrEmpty(contact?.Github)) links.Add(("GitHub", contact.Github));
            }

            var pdf = Document.Create(doc =>
            {
                doc.Page(page =>
                {
                    page.Size(PageSizes.A4);
                    page.MarginHorizontal(40);
                    page.MarginVertical(36);
                    page.DefaultTextStyle(x => x.FontSize(9.5f).FontColor(Navy).LineHeight(1.35f));

                    // ---------- Başlık (yalnızca ilk sayfada) ----------
                    void BuildHeader(IContainer hc) => hc.PaddingBottom(2).Column(header =>
                    {
                        header.Item().Row(row =>
                        {
                            if (photo != null)
                                row.ConstantItem(72).Height(72).Image(photo).FitArea();
                            if (photo != null)
                                row.ConstantItem(16);

                            row.RelativeItem().AlignMiddle().Column(c =>
                            {
                                c.Item().Text(name).FontSize(22).Bold().FontColor(Blue);
                                if (!string.IsNullOrWhiteSpace(title))
                                    c.Item().Text(title).FontSize(12).SemiBold().FontColor(Red);

                                c.Item().PaddingTop(4).Text(t =>
                                {
                                    var first = true;
                                    void Sep() { if (!first) t.Span("   •   ").FontColor(Line); first = false; }
                                    if (!string.IsNullOrWhiteSpace(location)) { Sep(); t.Span(location).FontColor(Muted); }
                                    if (!string.IsNullOrWhiteSpace(email)) { Sep(); t.Hyperlink(email, $"mailto:{email}").FontColor(Muted); }
                                });
                                if (links.Any())
                                {
                                    c.Item().Text(t =>
                                    {
                                        for (var i = 0; i < links.Count; i++)
                                        {
                                            if (i > 0) t.Span("   •   ").FontColor(Line);
                                            t.Hyperlink(ShortUrl(links[i].Url), links[i].Url).FontColor(Blue);
                                        }
                                    });
                                }
                            });
                        });
                        header.Item().PaddingTop(12).LineHorizontal(2).LineColor(Blue);
                    });

                    // ---------- İçerik ----------
                    page.Content().Column(col =>
                    {
                        col.Spacing(14);
                        col.Item().Element(BuildHeader);

                        if (!string.IsNullOrWhiteSpace(summary))
                        {
                            col.Item().Element(c => Section(c, "Hakkımda"));
                            col.Item().Text(Clean(summary)).Justify();
                        }

                        if (experiences.Any())
                        {
                            col.Item().Element(c => Section(c, "Deneyim"));
                            foreach (var e in experiences)
                            {
                                col.Item().ShowEntire().Column(c =>
                                {
                                    c.Item().Row(r =>
                                    {
                                        r.RelativeItem().Text(t =>
                                        {
                                            t.Span(e.Title).Bold();
                                            if (!string.IsNullOrWhiteSpace(e.CompanyName))
                                                t.Span($"  —  {e.CompanyName}").SemiBold().FontColor(Blue);
                                        });
                                        r.AutoItem().Text($"{e.Duration}  ·  {e.WorkType}").FontSize(8.5f).FontColor(Muted);
                                    });
                                    if (!string.IsNullOrWhiteSpace(e.SideTitle))
                                        c.Item().Text(e.SideTitle).FontSize(8.5f).Italic().FontColor(Red);
                                    c.Item().PaddingTop(2).Text(Clean(e.Description)).FontColor(Muted);
                                });
                            }
                        }

                        if (educations.Any())
                        {
                            col.Item().Element(c => Section(c, "Eğitim"));
                            foreach (var e in educations)
                            {
                                col.Item().ShowEntire().Column(c =>
                                {
                                    c.Item().Row(r =>
                                    {
                                        r.RelativeItem().Text(t =>
                                        {
                                            t.Span(e.Title).Bold();
                                            if (!string.IsNullOrWhiteSpace(e.SubTitle))
                                                t.Span($"  —  {e.SubTitle}").SemiBold().FontColor(Blue);
                                        });
                                        r.AutoItem().Text(e.Duration).FontSize(8.5f).FontColor(Muted);
                                    });
                                    c.Item().PaddingTop(2).Text(Clean(e.Description)).FontColor(Muted);
                                });
                            }
                        }

                        if (skillGroups.Any())
                        {
                            col.Item().ShowEntire().Column(c =>
                            {
                                c.Spacing(3);
                                c.Item().PaddingBottom(4).Element(s => Section(s, "Yetenekler"));
                                foreach (var g in skillGroups)
                                {
                                    c.Item().Text(t =>
                                    {
                                        t.Span($"{g.Key}: ").Bold();
                                        t.Span(string.Join(", ", g.Select(s => s.SkillName))).FontColor(Muted);
                                    });
                                }
                            });
                        }

                        if (projects.Any())
                        {
                            col.Item().Element(c => Section(c, "Projeler"));
                            foreach (var p in projects)
                            {
                                col.Item().ShowEntire().Column(c =>
                                {
                                    c.Item().Text(t =>
                                    {
                                        t.Span(p.ProjectName).Bold();
                                        if (p.Category != null)
                                            t.Span($"  ·  {p.Category.CategoryName}").FontSize(8.5f).FontColor(Red);
                                    });
                                    c.Item().PaddingTop(1).Text(Clean(p.ProjectDescription)).FontColor(Muted);
                                    var projectLinks = new[] { p.GithubUrl, p.ProjectUrl }.Where(u => !string.IsNullOrWhiteSpace(u)).ToList();
                                    if (projectLinks.Any())
                                    {
                                        c.Item().Text(t =>
                                        {
                                            for (var i = 0; i < projectLinks.Count; i++)
                                            {
                                                if (i > 0) t.Span("   ");
                                                t.Hyperlink(ShortUrl(projectLinks[i]!), projectLinks[i]!).FontSize(8.5f).FontColor(Blue);
                                            }
                                        });
                                    }
                                });
                            }
                        }

                        if (certificates.Any())
                        {
                            col.Item().ShowEntire().Column(c =>
                            {
                                c.Spacing(3);
                                c.Item().PaddingBottom(4).Element(s => Section(s, "Sertifikalar"));
                                foreach (var cert in certificates)
                                {
                                    c.Item().Row(r =>
                                    {
                                        r.RelativeItem().Text(t =>
                                        {
                                            if (!string.IsNullOrWhiteSpace(cert.CertificateUrl))
                                                t.Hyperlink(cert.Title, cert.CertificateUrl).SemiBold().FontColor(Blue);
                                            else
                                                t.Span(cert.Title).SemiBold();
                                            t.Span($"  —  {cert.Issuer}").FontColor(Muted);
                                        });
                                        r.AutoItem().Text(cert.Year).FontSize(8.5f).FontColor(Muted);
                                    });
                                }
                            });
                        }
                    });

                    page.Footer().AlignCenter().Text(t =>
                    {
                        t.DefaultTextStyle(x => x.FontSize(7.5f).FontColor(Muted));
                        t.Span($"{name}  ·  {DateTime.Now:dd.MM.yyyy}  ·  ");
                        t.CurrentPageNumber();
                        t.Span(" / ");
                        t.TotalPages();
                    });
                });
            }).GeneratePdf();

            var fileName = $"{ToFileSafe(name)}_CV.pdf";
            return (pdf, fileName);
        }

        private static void Section(IContainer container, string title)
        {
            container.PaddingTop(2).Column(c =>
            {
                c.Item().Text(title.ToUpper(new System.Globalization.CultureInfo("tr-TR")))
                    .FontSize(11).Bold().FontColor(Blue).LetterSpacing(0.05f);
                c.Item().PaddingTop(2).Row(r =>
                {
                    r.ConstantItem(28).LineHorizontal(2).LineColor(Red);
                    r.RelativeItem().PaddingTop(0.5f).LineHorizontal(1).LineColor(Line);
                });
            });
        }

        private byte[]? LoadLocalImage(string? webPath)
        {
            if (string.IsNullOrWhiteSpace(webPath) || !webPath.StartsWith('/')) return null;
            var root = Path.GetFullPath(_env.WebRootPath);
            var full = Path.GetFullPath(Path.Combine(root, webPath.TrimStart('/')));
            if (!full.StartsWith(root) || !File.Exists(full)) return null;
            return File.ReadAllBytes(full);
        }

        private static string Clean(string text) =>
            string.Join(" ", text.Split(new[] { '\r', '\n' }, StringSplitOptions.RemoveEmptyEntries).Select(x => x.Trim()));

        private static string ShortUrl(string url) =>
            url.Replace("https://", "").Replace("http://", "").Replace("www.", "").TrimEnd('/');

        private static string ToFileSafe(string text)
        {
            var map = new Dictionary<char, char>
            {
                ['ç'] = 'c', ['Ç'] = 'C', ['ğ'] = 'g', ['Ğ'] = 'G', ['ı'] = 'i', ['İ'] = 'I',
                ['ö'] = 'o', ['Ö'] = 'O', ['ş'] = 's', ['Ş'] = 'S', ['ü'] = 'u', ['Ü'] = 'U', [' '] = '_'
            };
            var chars = text.Select(c => map.TryGetValue(c, out var r) ? r : c)
                .Where(c => char.IsLetterOrDigit(c) || c == '_' || c == '-').ToArray();
            return chars.Length == 0 ? "CV" : new string(chars);
        }
    }
}
