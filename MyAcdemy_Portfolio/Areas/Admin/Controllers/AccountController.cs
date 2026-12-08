using System.Security.Claims;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using MyAcdemy_Portfolio.Context;
using MyAcdemy_Portfolio.Entities;

namespace MyAcdemy_Portfolio.Areas.Admin.Controllers
{
    [Area("Admin")]
    public class AccountController : Controller
    {
        private readonly PortfolioContext _context;
        private readonly IPasswordHasher<AdminUser> _hasher;

        public AccountController(PortfolioContext context, IPasswordHasher<AdminUser> hasher)
        {
            _context = context;
            _hasher = hasher;
        }

        [AllowAnonymous]
        [HttpGet]
        public IActionResult Login(string? returnUrl = null)
        {
            if (User.Identity?.IsAuthenticated == true)
                return RedirectToAction("Index", "Dashboard", new { area = "Admin" });

            ViewBag.ReturnUrl = returnUrl;
            return View();
        }

        [AllowAnonymous]
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Login(string username, string password, string? returnUrl = null)
        {
            var user = _context.AdminUsers.FirstOrDefault(x => x.Username == (username ?? "").Trim());
            var result = user == null
                ? PasswordVerificationResult.Failed
                : _hasher.VerifyHashedPassword(user, user.PasswordHash, password ?? "");

            if (result == PasswordVerificationResult.Failed)
            {
                await Task.Delay(1000); // kaba kuvvet denemelerini yavaşlatır
                ViewBag.ReturnUrl = returnUrl;
                ViewBag.Error = "Kullanıcı adı veya şifre hatalı.";
                return View();
            }

            if (result == PasswordVerificationResult.SuccessRehashNeeded)
            {
                user!.PasswordHash = _hasher.HashPassword(user, password!);
                _context.SaveChanges();
            }

            var identity = new ClaimsIdentity(
                new[]
                {
                    new Claim(ClaimTypes.NameIdentifier, user!.AdminUserID.ToString()),
                    new Claim(ClaimTypes.Name, user.Username),
                    new Claim(ClaimTypes.Role, "Admin")
                },
                CookieAuthenticationDefaults.AuthenticationScheme);

            await HttpContext.SignInAsync(
                CookieAuthenticationDefaults.AuthenticationScheme,
                new ClaimsPrincipal(identity),
                new AuthenticationProperties { IsPersistent = true });

            if (!string.IsNullOrEmpty(returnUrl) && Url.IsLocalUrl(returnUrl))
                return LocalRedirect(returnUrl);

            return RedirectToAction("Index", "Dashboard", new { area = "Admin" });
        }

        [AllowAnonymous]
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Logout()
        {
            await HttpContext.SignOutAsync(CookieAuthenticationDefaults.AuthenticationScheme);
            return RedirectToAction("Login");
        }

        [HttpGet]
        public IActionResult ChangePassword() => View();

        [HttpPost]
        [ValidateAntiForgeryToken]
        public IActionResult ChangePassword(string currentPassword, string newPassword, string newPasswordConfirm)
        {
            var id = int.TryParse(User.FindFirstValue(ClaimTypes.NameIdentifier), out var x) ? x : 0;
            var user = _context.AdminUsers.Find(id);
            if (user == null) return RedirectToAction("Login");

            string? error = null;
            if (_hasher.VerifyHashedPassword(user, user.PasswordHash, currentPassword ?? "") == PasswordVerificationResult.Failed)
                error = "Mevcut şifre hatalı.";
            else if (string.IsNullOrWhiteSpace(newPassword) || newPassword.Length < 8)
                error = "Yeni şifre en az 8 karakter olmalıdır.";
            else if (newPassword != newPasswordConfirm)
                error = "Yeni şifreler birbiriyle eşleşmiyor.";

            if (error != null)
            {
                ViewBag.Error = error;
                return View();
            }

            user.PasswordHash = _hasher.HashPassword(user, newPassword);
            _context.SaveChanges();
            TempData["Success"] = "Şifreniz güncellendi.";
            return RedirectToAction("ChangePassword");
        }
    }
}
