namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;

/// <summary>What a person can enter about a price. Every field is optional; the pipeline decides whether what is there is enough.</summary>
public abstract class CaptureFieldsModel : AbstractValidatableModel, IModel
{
    public const string AmountMaximum = "999999999";

    [AutoTrim, MaxLength(DbEntity.Capture.MaxLengthValues.ScannedBarcode)]
    public string? ScannedBarcode { get; set; }

    /// <summary>The manufacturer's barcode on the package. When present it identifies the product; <see cref="ScannedBarcode"/> is then the shelf tag's code.</summary>
    [AutoTrim, MaxLength(DbEntity.Capture.MaxLengthValues.ProductBarcode)]
    public string? ProductBarcode { get; set; }

    [Range(typeof(decimal), "0", AmountMaximum, ParseLimitsInInvariantCulture = true)]
    public decimal? Price { get; set; }

    /// <summary>A mandatory deposit on top of <see cref="Price"/>, which never includes it. Zero says there is none, even where the photo showed one.</summary>
    [Range(typeof(decimal), "0", AmountMaximum, ParseLimitsInInvariantCulture = true)]
    public decimal? DepositAmount { get; set; }

    [AutoTrim, MaxLength(DbEntity.Capture.MaxLengthValues.CurrencyCode)]
    public string? CurrencyCode { get; set; }

    [EnumDataType(typeof(PriceTypeConstants))]
    public PriceTypeConstants? PriceType { get; set; }

    [AutoTrim, MaxLength(DbEntity.Capture.MaxLengthValues.NameRaw)]
    public string? Name { get; set; }

    /// <summary>The name in English. Sending back the translation unchanged is not a correction.</summary>
    [AutoTrim, MaxLength(DbEntity.Capture.MaxLengthValues.NameEn)]
    public string? NameEn { get; set; }

    [AutoTrim, MaxLength(DbEntity.Capture.MaxLengthValues.Brand)]
    public string? Brand { get; set; }

    [Range(typeof(decimal), "0", AmountMaximum, ParseLimitsInInvariantCulture = true)]
    public decimal? Quantity { get; set; }

    [EnumDataType(typeof(UnitConstants))]
    public UnitConstants? Unit { get; set; }

    [Range(typeof(decimal), "0", AmountMaximum, ParseLimitsInInvariantCulture = true)]
    public decimal? UnitPriceLabel { get; set; }
}
