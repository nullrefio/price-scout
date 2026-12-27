namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;

/// <summary>What a shelf tag or advertisement printed beyond the entered fields.</summary>
public class CaptureTagModel
{
    /// <summary>A product code derived from the tag and not confirmed. Null once there is a verified one.</summary>
    public string? CandidateGtin { get; internal set; }

    public string? PriceBadge { get; internal set; }

    public decimal? Savings { get; internal set; }

    public string? ValidFrom { get; internal set; }

    public string? ValidUntil { get; internal set; }

    public string? ValidUntilDate { get; internal set; }

    public int? DealQuantity { get; internal set; }

    public decimal? DealTotal { get; internal set; }

    /// <summary>The struck-through price of a sale tag.</summary>
    public decimal? RegularPrice { get; internal set; }

    /// <summary>A date the tag prints about the price, as yyyy-MM-dd. Whether the price starts or ends then is not known.</summary>
    public string? PriceDate { get; internal set; }

    public string? RawSize { get; internal set; }

    public List<string> ShelfCodes { get; internal set; } = [];
}

/// <summary>A product already in the catalog that a capture without a code may be of. Offered, never assigned.</summary>
public class ProductSuggestionModel
{
    public Guid ProductId { get; internal set; }

    public string Gtin { get; internal set; } = string.Empty;

    public string Name { get; internal set; } = string.Empty;

    public string? Brand { get; internal set; }

    public decimal Quantity { get; internal set; }

    public UnitConstants Unit { get; internal set; }
}
