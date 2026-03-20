using Microsoft.AspNetCore.Mvc;
using backend.Data;
using backend.Models;
using backend.DTOs;
using Microsoft.EntityFrameworkCore;

namespace backend.Controllers;

[ApiController]
[Route("api/[controller]")]
public class AuthController : ControllerBase {
    private readonly ApplicationDbContext _context;

    public AuthController(ApplicationDbContext context) => _context = context;

    [HttpPost("register")]
    public async Task<IActionResult> Register([FromBody] RegisterDto data) {
        if (await _context.Users.AnyAsync(u => u.Email == data.Email))
            return BadRequest("Email already in use.");

        var newUser = new User {
            FirstName = data.FirstName,
            LastName = data.LastName,
            Email = data.Email,
            Password = data.Password // Napomena: U produkciji uvijek hashiraj lozinku!
        };

        _context.Users.Add(newUser);
        await _context.SaveChangesAsync();
        return Ok(new { message = "User registered successfully" });
    }

    [HttpPost("login")]
    public async Task<IActionResult> Login([FromBody] LoginDto data) {
        var user = await _context.Users.FirstOrDefaultAsync(u => 
            u.Email == data.Email && u.Password == data.Password);

        if (user == null) return Unauthorized("Invalid credentials.");

        return Ok(new { 
            Id = user.Id, 
            FirstName = user.FirstName, 
            LastName = user.LastName 
        });
    }
}