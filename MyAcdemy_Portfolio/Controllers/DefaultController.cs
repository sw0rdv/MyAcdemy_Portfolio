using Microsoft.AspNetCore.Mvc;
using MyAcdemy_Portfolio.Context;
using MyAcdemy_Portfolio.Entities;
using MyAcdemy_Portfolio.Helpers;

namespace MyAcdemy_Portfolio.Controllers
{
    public class DefaultController : Controller
    {
        private readonly PortfolioContext _context;

        public DefaultController(PortfolioContext context)
        {
            _context = context;
        }

        public IActionResult Index()
        {
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public IActionResult SendMessage(Message message)
        {
            ModelState.Remove(nameof(Message.SendDate));
            ModelState.Remove(nameof(Message.IsRead));
            if (!ModelState.IsValid)
            {
                var errors = ModelState
                    .Where(x => x.Value!.Errors.Count > 0)
                    .ToDictionary(x => x.Key, x => x.Value!.Errors.First().ErrorMessage);
                return BadRequest(new { success = false, errors });
            }
            message.SendDate = DateTime.Now;
            message.IsRead = false;
            _context.Messages.Add(message);
            _context.SaveChanges();
            return Json(new { success = true });
        }

        public IActionResult DownloadCv([FromServices] CvPdfGenerator generator)
        {
            var (pdf, fileName) = generator.Generate();
            return File(pdf, "application/pdf", fileName);
        }
    }
}
