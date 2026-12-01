using AuthProductsApi.Data;
using AuthProductsApi.DTOs;
using AuthProductsApi.Models;
using AuthProductsApi.Services;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace AuthProductsApi.Controllers;

[ApiController]
[Route("api/[controller]")]
public class AuthController(
    AppDbContext db,
    IPasswordHasher<User> passwordHasher,
    TokenService tokenService) : ControllerBase
{
    [HttpPost("register")]
    public async Task<ActionResult<AuthResponse>> Register([FromBody] RegisterRequest request)
    {
        var emailNormalized = request.Email.Trim().ToLowerInvariant();
        var usernameNormalized = request.Username.Trim();

        var exists = await db.Users.AnyAsync(u =>
            u.Email.ToLower() == emailNormalized ||
            u.Username.ToLower() == usernameNormalized.ToLower());

        if (exists)
        {
            return Conflict(new { message = "Email or username is already registered." });
        }

        var user = new User
        {
            FullName = request.FullName.Trim(),
            Username = usernameNormalized,
            Email = emailNormalized
        };
        user.PasswordHash = passwordHasher.HashPassword(user, request.Password);

        db.Users.Add(user);
        await db.SaveChangesAsync();

        var token = tokenService.CreateToken(user);

        return CreatedAtAction(nameof(Register), new AuthResponse
        {
            Message = "User registered successfully.",
            Token = token,
            User = ToDto(user)
        });
    }

    [HttpPost("login")]
    public async Task<ActionResult<AuthResponse>> Login([FromBody] LoginRequest request)
    {
        var identifier = request.EmailOrUsername.Trim().ToLowerInvariant();

        var user = await db.Users.FirstOrDefaultAsync(u =>
            u.Email.ToLower() == identifier ||
            u.Username.ToLower() == identifier);

        if (user is null)
        {
            return Unauthorized(new { message = "Invalid email/username or password." });
        }

        var verification = passwordHasher.VerifyHashedPassword(user, user.PasswordHash, request.Password);
        if (verification == PasswordVerificationResult.Failed)
        {
            return Unauthorized(new { message = "Invalid email/username or password." });
        }

        var token = tokenService.CreateToken(user);

        return Ok(new AuthResponse
        {
            Message = "Login successful.",
            Token = token,
            User = ToDto(user)
        });
    }

    private static UserDto ToDto(User user) => new()
    {
        Id = user.Id,
        FullName = user.FullName,
        Username = user.Username,
        Email = user.Email
    };
}
