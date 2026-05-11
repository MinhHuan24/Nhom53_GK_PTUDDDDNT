using FoodBackend.Data;
using Microsoft.AspNetCore.Mvc;

namespace FoodBackend.Controllers;

[ApiController]
[Route("api/[controller]")]
public class FoodsController : ControllerBase
{
    private readonly AppDbContext _context;

    public FoodsController(AppDbContext context)
    {
        _context = context;
    }

    [HttpGet]
    public IActionResult GetFoods()
    {
        var foods = _context.Foods.ToList();

        return Ok(foods);
    }

    [HttpGet("category/{id}")]
    public IActionResult GetByCategory(int id)
    {
        var foods = _context.Foods
            .Where(x => x.CategoryId == id)
            .ToList();

        return Ok(foods);
    }
}