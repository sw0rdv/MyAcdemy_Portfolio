using System.ComponentModel.DataAnnotations;

namespace MyAcdemy_Portfolio.Entities
{
    public class AdminUser
    {
        public int AdminUserID { get; set; }

        [Required, StringLength(50)]
        public string Username { get; set; } = "";

        // ASP.NET Core Identity PasswordHasher (PBKDF2) çıktısı; düz şifre saklanmaz.
        [Required, StringLength(500)]
        public string PasswordHash { get; set; } = "";
    }
}
