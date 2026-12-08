using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace MyAcdemy_Portfolio.Entities
{
    public class SocialMedia
    {
        public int SocialMediaID { get; set; }

        [Required(ErrorMessage = "Platform adı zorunludur.")]
        [StringLength(50, ErrorMessage = "Platform adı en fazla 50 karakter olabilir.")]
        public string PlatformName { get; set; } = "";

        [Required(ErrorMessage = "Profil adresi zorunludur.")]
        [Url(ErrorMessage = "Geçerli bir adres giriniz (https://...).")]
        [StringLength(300)]
        public string Url { get; set; } = "";

        [StringLength(30, ErrorMessage = "Telefon numarası en fazla 30 karakter olabilir.")]
        public string? PhoneNumber { get; set; }

        [NotMapped]
        public bool IsWhatsApp => IconClass == "bi-whatsapp";

        [NotMapped]
        public string DisplayText
        {
            get
            {
                if (IsWhatsApp)
                {
                    if (!string.IsNullOrWhiteSpace(PhoneNumber)) return PhoneNumber;
                    var digits = new string(Url.Split('?')[0].Where(char.IsDigit).ToArray());
                    if (digits.Length >= 10) return "+" + digits;
                }
                return Url.Replace("https://", "").Replace("http://", "").Replace("www.", "").TrimEnd('/');
            }
        }

        [Required(ErrorMessage = "İkon seçiniz.")]
        [StringLength(50)]
        public string IconClass { get; set; } = "bi-link-45deg";

        [Range(0, 100, ErrorMessage = "Sıra 0 ile 100 arasında olmalıdır.")]
        public int DisplayOrder { get; set; }

        public bool IsActive { get; set; } = true;
    }
}
