namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;

/// <summary>
/// A capture as its owner sees it. Apart from <see cref="ScannedBarcode"/> and <see cref="ProductBarcode"/>, a value is what was entered, or else what was read from the photo, or else what the product already had; an accepted capture shows what was recorded.
/// </summary>
[ReadOnly(true)]
public class CaptureModel : AbstractValidatableModel, IModel
{
    [Required]
    [Sortable(AppendLast = true, MappedField = nameof(DbEntity.Capture.Id))]
    public Guid CaptureId { get; internal set; }

    [Required]
    public Guid ClientCaptureId { get; internal set; }

    /// <summary>For a capture cut from another's photo, that capture's client id.</summary>
    public Guid? PhotoClientCaptureId { get; internal set; }

    /// <summary>For a tag cut from a photo of several, where it lies in that photo, so that only the tag is shown. Null for a photo of one tag.</summary>
    public TagPositionModel? PhotoBox { get; internal set; }

    [Required, EnumDataType(typeof(CaptureStatusConstants))]
    public CaptureStatusConstants Status { get; internal set; }

    [Required]
    public Guid StoreId { get; internal set; }

    [Required, MaxLength(DbEntity.Store.MaxLengthValues.Name)]
    public string StoreName { get; internal set; } = string.Empty;

    /// <summary>UTC.</summary>
    [Required, LocalDateTimeRange]
    [Sortable(IsDefault = true, IsDefaultAsc = false)]
    public LocalDateTime ObservedAt { get; internal set; }

    [MaxLength(DbEntity.Capture.MaxLengthValues.ScannedBarcode)]
    public string? ScannedBarcode { get; internal set; }

    [MaxLength(DbEntity.Capture.MaxLengthValues.ProductBarcode)]
    public string? ProductBarcode { get; internal set; }

    /// <summary>The verified product code, 14 digits. Null until one has been established.</summary>
    [MaxLength(DbEntity.Capture.MaxLengthValues.ProductGtin)]
    public string? ProductGtin { get; internal set; }

    /// <summary>The store's country, ISO 3166-1 alpha-2, for suggesting a currency.</summary>
    [Required, MaxLength(DbEntity.Store.MaxLengthValues.CountryCode)]
    public string StoreCountryCode { get; internal set; } = string.Empty;

    /// <summary>The store's chain is verified to print the product's barcode on its tags.</summary>
    [Required]
    public bool TagBarcodeIsProductCode { get; internal set; }

    /// <summary><c>Decoded</c> or <c>PrintedDigits</c>; null when typed or unknown.</summary>
    [MaxLength(20)]
    public string? TagBarcodeSource { get; internal set; }

    /// <summary>As <see cref="TagBarcodeSource"/>, for <see cref="ProductBarcode"/>.</summary>
    [MaxLength(20)]
    public string? ProductBarcodeSource { get; internal set; }

    /// <summary>The tag and the package carry the same product code.</summary>
    [Required]
    public bool BarcodesMatch { get; internal set; }

    /// <summary>What is known about this chain's tags, and only when one capture is asked for.</summary>
    [MaxLength(200)]
    public string? TagBarcodeEvidence { get; internal set; }

    /// <summary>Null when the label printed nothing of this kind.</summary>
    public CaptureTagModel? Tag { get; internal set; }

    /// <summary>At most two, and only when one capture is asked for.</summary>
    [Required]
    public List<ProductSuggestionModel> Suggestions { get; internal set; } = [];

    public decimal? Price { get; internal set; }

    /// <summary>Paid on top of <see cref="Price"/>. Null when there is none.</summary>
    public decimal? DepositAmount { get; internal set; }

    [MaxLength(DbEntity.Capture.MaxLengthValues.CurrencyCode)]
    public string? CurrencyCode { get; internal set; }

    [EnumDataType(typeof(PriceTypeConstants))]
    public PriceTypeConstants? PriceType { get; internal set; }

    [MaxLength(DbEntity.Capture.MaxLengthValues.NameRaw)]
    public string? Name { get; internal set; }

    [MaxLength(DbEntity.Capture.MaxLengthValues.NameEn)]
    public string? NameEn { get; internal set; }

    /// <summary>True when <see cref="NameEn"/> is a machine translation that nobody has corrected.</summary>
    [Required]
    public bool NameEnIsMachine { get; internal set; }

    [MaxLength(DbEntity.Product.MaxLengthValues.NameLanguage)]
    public string? NameLanguage { get; internal set; }

    [MaxLength(DbEntity.Capture.MaxLengthValues.Brand)]
    public string? Brand { get; internal set; }

    public decimal? Quantity { get; internal set; }

    [EnumDataType(typeof(UnitConstants))]
    public UnitConstants? Unit { get; internal set; }

    public decimal? UnitPriceLabel { get; internal set; }

    [Required]
    public List<string> ReviewReasons { get; internal set; } = [];

    /// <summary>Per field, <c>confident</c> or <c>check</c>, for a capture waiting for its contributor. A field with no signal is left out.</summary>
    [Required]
    public Dictionary<string, string> FieldChecks { get; internal set; } = [];

    public Guid? ProductId { get; internal set; }

    /// <summary>Recorded without the contributor looking at it.</summary>
    public bool VerifiedAutomatically { get; internal set; }
}

/// <summary>A rectangle in a photo, as fractions (0 to 1) of its width and height from the top left.</summary>
[ReadOnly(true)]
public class TagPositionModel
{
    [Required]
    public double X { get; internal set; }

    [Required]
    public double Y { get; internal set; }

    [Required]
    public double Width { get; internal set; }

    [Required]
    public double Height { get; internal set; }
}
