using Microsoft.AspNetCore.Mvc;
using FoodBackend.Data; // Đảm bảo đúng namespace của AppDbContext
using FoodBackend.Models; // Đảm bảo đúng namespace của Order

namespace FoodBackend.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class OrdersController : ControllerBase
    {
        private readonly AppDbContext _context;

        public OrdersController(AppDbContext context)
        {
            _context = context;
        }

        [HttpPost]
        public IActionResult CreateOrder(Order order)
        {
            try
            {
                _context.Orders.Add(order);
                _context.SaveChanges();
                return Ok(new { message = "Thanh toán thành công!", orderId = order.Id });
            }
            catch (System.Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }
    }
}