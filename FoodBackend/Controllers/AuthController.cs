using FoodBackend.Data;
using FoodBackend.Models;
using Microsoft.AspNetCore.Mvc;

namespace FoodBackend.Controllers;

[ApiController]
[Route("api/[controller]")]
public class AuthController : ControllerBase
{
    private readonly AppDbContext _context;

    public AuthController(AppDbContext context)
    {
        _context = context;
    }

    [HttpPost("register")]
    public IActionResult Register(User user)
    {
        _context.Users.Add(user);

        _context.SaveChanges();

        return Ok(user);
    }

    [HttpPost("login")]
    public IActionResult Login(User model)
    {
        var user = _context.Users.FirstOrDefault(x =>
            x.Email == model.Email &&
            x.Password == model.Password);

        if (user == null)
        {
            return BadRequest("Invalid account");
        }

        return Ok(user);
    }
}