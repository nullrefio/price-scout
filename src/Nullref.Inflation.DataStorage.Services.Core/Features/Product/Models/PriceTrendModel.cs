namespace Nullref.Inflation.DataStorage.Services.Core.Features.Product.Models;

/// <summary>The median regular unit price of one month, in one country and currency.</summary>
[ReadOnly(true)]
public class PriceTrendModel : AbstractValidatableModel, IModel
{
    [Required, LocalDateRange]
    public LocalDate Month { get; internal set; }

    [Required, MaxLength(DbEntity.Store.MaxLengthValues.CountryCode)]
    public string CountryCode { get; internal set; } = string.Empty;

    [Required, MaxLength(DbEntity.PriceObservation.MaxLengthValues.CurrencyCode)]
    public string CurrencyCode { get; internal set; } = string.Empty;

    /// <summary>What the price is per: kilogram, litre or piece.</summary>
    [Required, EnumDataType(typeof(UnitConstants))]
    public UnitConstants Unit { get; internal set; }

    [Required]
    public decimal MedianUnitPrice { get; internal set; }

    /// <summary>The median pack size, in the unit the price is per, so that a shrinking pack shows.</summary>
    [Required]
    public decimal PackSize { get; internal set; }

    [Required]
    public int ObservationCount { get; internal set; }
}
