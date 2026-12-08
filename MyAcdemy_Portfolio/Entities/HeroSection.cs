namespace MyAcdemy_Portfolio.Entities
{
    public class HeroSection
    {
        public int HeroSectionId { get; set; }
        public string Title { get; set; }
        public string SubTitle { get; set; }
        public string Description { get; set; }
        public string ImageUrl { get; set; }

        public string? TypingTexts { get; set; }

        public string? Card1Title { get; set; }
        public string? Card1SubTitle { get; set; }
        public string? Card2Title { get; set; }
        public string? Card2SubTitle { get; set; }
    }
}
