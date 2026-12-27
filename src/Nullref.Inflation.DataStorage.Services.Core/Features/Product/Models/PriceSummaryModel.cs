namespace Nullref.Inflation.DataStorage.Services.Core.Features.Product.Models;

/// <summary>What one product costs in one country, currency and unit, over the 180 days up to its latest price there.</summary>
[ReadOnly(true)]
public class PriceSummaryCountryModel : AbstractValidatableModel, IModel
{
    [Required, MaxLength(DbEntity.Store.MaxLengthValues.CountryCode)]
    public string CountryCode { get; internal set; } = string.Empty;

    [Required, MaxLength(DbEntity.PriceObservation.MaxLengthValues.CurrencyCode)]
    public string CurrencyCode { get; internal set; } = string.Empty;

    /// <summary>What the prices are per: kilogram, litre or piece.</summary>
    [Required, EnumDataType(typeof(UnitConstants))]
    public UnitConstants Unit { get; internal set; }

    [Required, LocalDateTimeRange]
    public LocalDateTime LatestObservedAt { get; internal set; }

    [Required]
    public int ObservationCount { get; internal set; }

    [Required]
    public int StoreCount { get; internal set; }

    [Required]
    public decimal MedianUnitPrice { get; internal set; }

    [Required]
    public decimal LowestUnitPrice { get; internal set; }

    [Required]
    public decimal HighestUnitPrice { get; internal set; }

    /// <summary>The price on the shelf, for the pack as it was sold, not per unit. Same prices and window as the unit figures.</summary>
    [Required]
    public decimal MedianPrice { get; internal set; }

    [Required]
    public decimal LowestPrice { get; internal set; }

    [Required]
    public decimal HighestPrice { get; internal set; }

    /// <summary>The newest shelf price, the one seen at <see cref="LatestObservedAt"/>.</summary>
    [Required]
    public decimal LatestPrice { get; internal set; }

    /// <summary>The state, or else the region, of the stores. Most prices first. Stores with neither are left out.</summary>
    [Required]
    public IReadOnlyList<PriceSummaryAreaModel> Areas { get; internal set; } = [];
}

[ReadOnly(true)]
public class PriceSummaryAreaModel : AbstractValidatableModel, IModel
{
    [Required, MaxLength(DbEntity.Store.MaxLengthValues.Region)]
    public string Area { get; internal set; } = string.Empty;

    [Required]
    public int ObservationCount { get; internal set; }

    [Required]
    public int StoreCount { get; internal set; }

    [Required]
    public decimal MedianUnitPrice { get; internal set; }
}
