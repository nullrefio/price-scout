namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

[ReadOnly(true)]
public class ProductActivityModel : AbstractValidatableModel, IModel
{
    [Required]
    public Guid ProductId { get; internal set; }

    [Required, MaxLength(DbEntity.Product.MaxLengthValues.Gtin)]
    public string Gtin { get; internal set; } = string.Empty;

    [Required, MaxLength(DbEntity.Product.MaxLengthValues.NameRaw)]
    public string Name { get; internal set; } = string.Empty;

    [MaxLength(DbEntity.Product.MaxLengthValues.Brand)]
    public string? Brand { get; internal set; }

    [Required]
    public int Observations { get; internal set; }
}
