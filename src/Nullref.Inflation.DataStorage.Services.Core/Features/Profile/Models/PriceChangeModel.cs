namespace Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Models;

/// <summary>One product's median unit price in its first recorded month and its latest.</summary>
[ReadOnly(true)]
public class PriceChangeModel : AbstractValidatableModel, IModel
{
    [Required]
    public Guid ProductId { get; internal set; }

    [Required, MaxLength(DbEntity.Product.MaxLengthValues.NameRaw)]
    public string Name { get; internal set; } = string.Empty;

    [Required, MaxLength(DbEntity.Store.MaxLengthValues.CountryCode)]
    public string CountryCode { get; internal set; } = string.Empty;

    [Required, MaxLength(DbEntity.PriceObservation.MaxLengthValues.CurrencyCode)]
    public string CurrencyCode { get; internal set; } = string.Empty;

    [Required, EnumDataType(typeof(UnitConstants))]
    public UnitConstants Unit { get; internal set; }

    [Required, LocalDateRange]
    public LocalDate FirstMonth { get; internal set; }

    [Required]
    public decimal FirstUnitPrice { get; internal set; }

    [Required]
    public decimal FirstPackSize { get; internal set; }

    [Required, LocalDateRange]
    public LocalDate LatestMonth { get; internal set; }

    [Required]
    public decimal LatestUnitPrice { get; internal set; }

    [Required]
    public decimal LatestPackSize { get; internal set; }

    [Required]
    public decimal ChangePercent { get; internal set; }
}
