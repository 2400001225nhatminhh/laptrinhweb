using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace WebTraSua.Models
{
    public class Product
    {
        public int Id { get; set; }

        [Required]
        [StringLength(150)]
        public string Name { get; set; } = string.Empty;

        [Column(TypeName = "decimal(18, 0)")]
        public decimal Price { get; set; }

        [Required]
        public string Description { get; set; } = string.Empty;

        [StringLength(300)]
        public string? ImageUrl { get; set; }
    }
}
