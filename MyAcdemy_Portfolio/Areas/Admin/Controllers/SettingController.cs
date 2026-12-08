using Microsoft.AspNetCore.Mvc;
using MyAcdemy_Portfolio.Context;
using MyAcdemy_Portfolio.Entities;

namespace MyAcdemy_Portfolio.Areas.Admin.Controllers
{
    [Area("Admin")]
    public class SettingController : Controller
    {
        private readonly PortfolioContext _context;

        public SettingController(PortfolioContext context)
        {
            _context = context;
        }

        public IActionResult Index() => RedirectToAction("UpdateSetting");

        [HttpGet]
        public IActionResult UpdateSetting()
        {
            var value = _context.Settings.FirstOrDefault() ?? new Setting();
            return View(value);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public IActionResult UpdateSetting(Setting setting)
        {
            if (!ModelState.IsValid) return View(setting);
            if (setting.SettingID == 0) _context.Settings.Add(setting);
            else _context.Settings.Update(setting);
            _context.SaveChanges();
            TempData["Success"] = "Ayarlar güncellendi.";
            return RedirectToAction("UpdateSetting");
        }
    }
}
