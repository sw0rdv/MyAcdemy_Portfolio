using Microsoft.AspNetCore.Mvc;
using MyAcdemy_Portfolio.Context;
using MyAcdemy_Portfolio.Entities;

namespace MyAcdemy_Portfolio.Areas.Admin.Controllers
{
    [Area("Admin")]
    public class SocialMediaController : Controller
    {
        private readonly PortfolioContext _context;

        public SocialMediaController(PortfolioContext context)
        {
            _context = context;
        }

        public IActionResult Index() => RedirectToAction("SocialMediaList");

        public IActionResult SocialMediaList()
        {
            var values = _context.SocialMedias
                .OrderBy(x => x.DisplayOrder)
                .ThenBy(x => x.PlatformName)
                .ToList();
            return View(values);
        }

        [HttpGet]
        public IActionResult CreateSocialMedia()
        {
            var nextOrder = (_context.SocialMedias.Max(x => (int?)x.DisplayOrder) ?? 0) + 1;
            return View(new SocialMedia { IsActive = true, DisplayOrder = nextOrder, IconClass = "bi-github" });
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public IActionResult CreateSocialMedia(SocialMedia socialMedia)
        {
            PrepareWhatsApp(socialMedia);
            if (!ModelState.IsValid) return View(socialMedia);
            _context.SocialMedias.Add(socialMedia);
            _context.SaveChanges();
            TempData["Success"] = "Sosyal medya hesabı eklendi.";
            return RedirectToAction("SocialMediaList");
        }

        [HttpGet]
        public IActionResult UpdateSocialMedia(int id)
        {
            var value = _context.SocialMedias.Find(id);
            if (value == null) return NotFound();
            // Numarası girilmemiş eski WhatsApp kayıtlarında numarayı wa.me linkinden doldur.
            if (value.IsWhatsApp && string.IsNullOrWhiteSpace(value.PhoneNumber))
            {
                var digits = new string(value.Url.Split('?')[0].Where(char.IsDigit).ToArray());
                if (digits.Length >= 10) value.PhoneNumber = "+" + digits;
            }
            return View(value);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public IActionResult UpdateSocialMedia(SocialMedia socialMedia)
        {
            PrepareWhatsApp(socialMedia);
            if (!ModelState.IsValid) return View(socialMedia);
            _context.SocialMedias.Update(socialMedia);
            _context.SaveChanges();
            TempData["Success"] = "Sosyal medya hesabı güncellendi.";
            return RedirectToAction("SocialMediaList");
        }

        public IActionResult DeleteSocialMedia(int id)
        {
            var value = _context.SocialMedias.Find(id);
            if (value != null)
            {
                _context.SocialMedias.Remove(value);
                _context.SaveChanges();
                TempData["Success"] = "Sosyal medya hesabı silindi.";
            }
            return RedirectToAction("SocialMediaList");
        }

        // WhatsApp için adres girilmez: telefon numarasından https://wa.me/<numara> linki üretilir.
        // Diğer platformlarda telefon alanı boşaltılır.
        private void PrepareWhatsApp(SocialMedia socialMedia)
        {
            if (!socialMedia.IsWhatsApp)
            {
                socialMedia.PhoneNumber = null;
                return;
            }

            ModelState.Remove(nameof(SocialMedia.Url));
            socialMedia.PhoneNumber = socialMedia.PhoneNumber?.Trim();
            var digits = new string((socialMedia.PhoneNumber ?? "").Where(char.IsDigit).ToArray());

            // Türkiye numaraları: 0555... veya 555... yazılırsa başına 90 eklenir.
            if (digits.Length == 11 && digits.StartsWith("0")) digits = "9" + digits;
            else if (digits.Length == 10 && digits.StartsWith("5")) digits = "90" + digits;

            if (digits.Length < 10 || digits.Length > 15)
            {
                ModelState.AddModelError(nameof(SocialMedia.PhoneNumber),
                    "Geçerli bir telefon numarası giriniz. Örn: +90 555 123 45 67");
                socialMedia.Url = "";
                return;
            }

            // Mevcut linkteki hazır mesaj (?text=...) korunur.
            var query = socialMedia.Url ?? "";
            query = query.Contains("wa.me/") && query.Contains('?') ? query[query.IndexOf('?')..] : "";
            socialMedia.Url = "https://wa.me/" + digits + query;
        }

        public IActionResult ToggleStatus(int id)
        {
            var value = _context.SocialMedias.Find(id);
            if (value != null)
            {
                value.IsActive = !value.IsActive;
                _context.SaveChanges();
                TempData["Success"] = value.IsActive ? "Hesap sitede gösteriliyor." : "Hesap sitede gizlendi.";
            }
            return RedirectToAction("SocialMediaList");
        }
    }
}
