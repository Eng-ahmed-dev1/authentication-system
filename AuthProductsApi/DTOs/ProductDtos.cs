using System.ComponentModel.DataAnnotations;

namespace AuthProductsApi.DTOs;

public class CreateProductRequest
{
    [Required, MaxLength(150)]
    public string Name { get; set; } = string.Empty;

    [MaxLength(500)]
    public string Description { get; set; } = string.Empty;

    [Range(0.01, 1_000_000)]
    public decimal Price { get; set; }

    [MaxLength(100)]
    public string Category { get; set; } = "General";

    [MaxLength(500)]
    public string ImageUrl { get; set; } = string.Empty;
}
