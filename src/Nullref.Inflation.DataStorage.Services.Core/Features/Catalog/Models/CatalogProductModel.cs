namespace Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Models;

[ReadOnly(true)]
public class CatalogProductModel : AbstractValidatableModel, IModel
{
    [Required]
    public Guid ProductId { get; internal set; }

    [Required, MaxLength(DbEntity.Product.MaxLengthValues.Gtin)]
    public string Gtin { get; internal set; } = string.Empty;

    /// <summary>The name as printed on the label.</summary>
    [Required, MaxLength(DbEntity.Product.MaxLengthValues.NameRaw)]
    public string Name { get; internal set; } = string.Empty;

    [MaxLength(DbEntity.Product.MaxLengthValues.NameEn)]
    public string? NameEn { get; internal set; }

    [MaxLength(DbEntity.Product.MaxLengthValues.Brand)]
    public string? Brand { get; internal set; }

    [Required]
    public decimal Quantity { get; internal set; }

    [Required, EnumDataType(typeof(UnitConstants))]
    public UnitConstants Unit { get; internal set; }

    [MaxLength(DbEntity.Product.MaxLengthValues.Grade)]
    public string? Grade { get; internal set; }
}
