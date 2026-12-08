using MyAcdemy_Portfolio.Entities;

namespace MyAcdemy_Portfolio.Areas.Admin.Models
{
    public class DashboardViewModel
    {
        public string AdminName { get; set; } = "Admin";

        public int TotalProjectCount { get; set; }
        public int ActiveProjectCount { get; set; }
        public int SkillCount { get; set; }
        public int ExperienceCount { get; set; }
        public int EducationCount { get; set; }
        public int TotalMessageCount { get; set; }
        public int UnreadMessageCount { get; set; }
        public int ReadMessageCount => TotalMessageCount - UnreadMessageCount;

        public List<Message> LastMessages { get; set; } = new();
        public List<Project> LastProjects { get; set; } = new();

        public List<CategoryProjectCount> CategorySummary { get; set; } = new();
    }

    public class CategoryProjectCount
    {
        public int CategoryID { get; set; }
        public string CategoryName { get; set; } = "";
        public int ProjectCount { get; set; }
    }
}
