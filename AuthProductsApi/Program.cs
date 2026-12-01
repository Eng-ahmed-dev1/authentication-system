using System.Text;
using AuthProductsApi.Data;
using AuthProductsApi.Models;
using AuthProductsApi.Services;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

builder.Services.AddDbContext<AppDbContext>(options =>
    options.UseSqlServer(builder.Configuration.GetConnectionString("DefaultConnection")));

builder.Services.AddScoped<IPasswordHasher<User>, PasswordHasher<User>>();
builder.Services.AddScoped<TokenService>();

var jwtKey = builder.Configuration["Jwt:Key"]!;
builder.Services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(options =>
    {
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuer = true,
            ValidateAudience = true,
            ValidateLifetime = true,
            ValidateIssuerSigningKey = true,
            ValidIssuer = builder.Configuration["Jwt:Issuer"],
            ValidAudience = builder.Configuration["Jwt:Audience"],
            IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtKey))
        };
    });

builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowAll", policy =>
        policy.AllowAnyOrigin().AllowAnyMethod().AllowAnyHeader());
});

var app = builder.Build();

using (var scope = app.Services.CreateScope())
{
    var db = scope.ServiceProvider.GetRequiredService<AppDbContext>();
    db.Database.EnsureCreated();

    if (!db.Products.Any())
    {
        db.Products.AddRange(
            new Product
            {
                Name = "Wireless Headphones",
                Description = "Noise-cancelling over-ear Bluetooth headphones with 30h battery.",
                Price = 89.99m,
                Category = "Electronics",
                ImageUrl = "https://picsum.photos/seed/headphones/400/300"
            },
            new Product
            {
                Name = "Mechanical Keyboard",
                Description = "Compact 75% RGB mechanical keyboard with tactile switches.",
                Price = 64.50m,
                Category = "Electronics",
                ImageUrl = "https://picsum.photos/seed/keyboard/400/300"
            },
            new Product
            {
                Name = "Running Shoes",
                Description = "Lightweight breathable sneakers built for daily training.",
                Price = 75.00m,
                Category = "Footwear",
                ImageUrl = "https://picsum.photos/seed/shoes/400/300"
            },
            new Product
            {
                Name = "Smart Watch",
                Description = "Fitness & heart-rate tracker with AMOLED display.",
                Price = 129.00m,
                Category = "Wearables",
                ImageUrl = "https://picsum.photos/seed/watch/400/300"
            },
            new Product
            {
                Name = "Coffee Maker",
                Description = "Compact espresso & drip coffee brewer for home desks.",
                Price = 110.00m,
                Category = "Home",
                ImageUrl = "https://picsum.photos/seed/coffee/400/300"
            },
            new Product
            {
                Name = "Backpack",
                Description = "Water-resistant 15.6-inch laptop backpack with USB port.",
                Price = 45.00m,
                Category = "Accessories",
                ImageUrl = "https://picsum.photos/seed/backpack/400/300"
            }
        );
        db.SaveChanges();
    }
}

if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseCors("AllowAll");
app.UseAuthentication();
app.UseAuthorization();
app.MapControllers();

app.Run();
