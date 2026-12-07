using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using WebTraSua.Data;

namespace WebTraSua.Controllers
{
    public class OrderController : Controller
    {
        private readonly AppDbContext _context;

        public OrderController(AppDbContext context)
        {
            _context = context;
        }

        // Màn hình hóa đơn sau khi thanh toán
        public async Task<IActionResult> Invoice(int id)
        {
            var userId = HttpContext.Session.GetInt32("UserId");
            if (userId == null)
            {
                return RedirectToAction("Login", "Account");
            }

            var order = await _context.Orders
                .Include(o => o.User)
                .Include(o => o.OrderDetails)
                .FirstOrDefaultAsync(o => o.Id == id && o.UserId == userId.Value);

            if (order == null)
            {
                return NotFound();
            }

            ViewBag.CartCount = await _context.CartItems
                .Where(c => c.UserId == userId.Value)
                .SumAsync(c => (int?)c.Quantity) ?? 0;

            return View(order);
        }
    }
}
