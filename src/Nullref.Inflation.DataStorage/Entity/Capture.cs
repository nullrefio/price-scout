namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>
/// One raw submission from a contributor. The entered fields are optional; <see cref="ContributorId"/> with <see cref="ClientCaptureId"/> is unique, so a retried upload finds the first one.
/// </summary>
public class Capture : AuditableEntityBase
{
    public readonly struct MaxLengthValues
    {
        public const int PhotoPath = 500;
        public const int UploadMode = 16;
        public const int ScannedBarcode = 64;
        public const int ProductBarcode = 64;
        public const int ProductGtin = 14;
        public const int CurrencyCode = 3;
        public const int NameRaw = Product.MaxLengthValues.NameRaw;
        public const int NameEn = Product.MaxLengthValues.NameEn;
        public const int Brand = Product.MaxLengthValues.Brand;
    }

    [PrimaryKeyExtended(clustered: false)]
    public Guid Id { get; internal set; } = Guid.NewGuid();

    [Required]
    public Guid ContributorId { get; set; }
    public virtual Contributor Contributor { get; set; }

    [Required]
    public Guid ClientCaptureId { get; set; }

    [Required]
    [Indexed]
    public Guid StoreId { get; set; }
    public virtual Store Store { get; set; }

    /// <summary>Null only for a capture received before sessions were recorded.</summary>
    [Indexed]
    public Guid? ScanSessionId { get; set; }
    public virtual ScanSession? ScanSession { get; set; }

    /// <summary>UTC.</summary>
    [Required]
    public DateTime ObservedAt { get; set; } = DateTime.UtcNow;

    /// <summary>The device's offset from UTC when it observed the price.</summary>
    [Required]
    public int UtcOffsetMinutes { get; set; }

    [Required]
    [EnumConstraint(typeof(CaptureStatusConstants))]
    public CaptureStatusConstants Status { get; set; } = CaptureStatusConstants.Unknown;

    /// <summary>Set when a photo came with the capture. The file itself is deleted once processing ends.</summary>
    [MaxLength(MaxLengthValues.PhotoPath)]
    public string? PhotoPath { get; set; }

    /// <summary>The shelf code: the barcode on the shelf tag, as the device or the label reader read it, not normalised.</summary>
    [MaxLength(MaxLengthValues.ScannedBarcode)]
    public string? ScannedBarcode { get; set; }

    /// <summary>The manufacturer's barcode on the package, as the device or the label reader read it, not normalised. When present it identifies the product.</summary>
    [MaxLength(MaxLengthValues.ProductBarcode)]
    public string? ProductBarcode { get; set; }

    /// <summary>The verified product code: 14 digits, set only by the pipeline and only from a code that passes <c>Gtin.IsProductCode</c>. <see cref="ScannedBarcode"/> stays the raw shelf code, which may be a shop's own.</summary>
    [MaxLength(MaxLengthValues.ProductGtin)]
    public string? ProductGtin { get; set; }

    /// <summary>Every barcode the phone decoded in the photo. Replace the whole list to change it.</summary>
    public List<DetectedBarcode>? DetectedBarcodes { get; set; }

    /// <summary>The tag and the package have carried two different product codes, whatever was chosen afterwards.</summary>
    [Required]
    public bool BarcodesDiffered { get; set; }

    public decimal? Price { get; set; }

    /// <summary>A mandatory deposit paid on top of <see cref="Price"/>, in the same currency. Zero means the contributor says there is none; null means nothing was entered.</summary>
    public decimal? DepositAmount { get; set; }

    [MaxLength(MaxLengthValues.CurrencyCode)]
    public string? CurrencyCode { get; set; }

    public PriceTypeConstants? PriceType { get; set; }

    [MaxLength(MaxLengthValues.NameRaw)]
    public string? NameRaw { get; set; }

    /// <summary>The English name as the contributor sent it back, which may be an untouched translation.</summary>
    [MaxLength(MaxLengthValues.NameEn)]
    public string? NameEn { get; set; }

    [MaxLength(MaxLengthValues.Brand)]
    public string? Brand { get; set; }

    public decimal? Quantity { get; set; }

    public UnitConstants? Unit { get; set; }

    /// <summary>The unit price printed on the label.</summary>
    public decimal? UnitPriceLabel { get; set; }

    /// <summary>What the extractor read from the photo. Replace the whole value to change it.</summary>
    public CaptureExtraction? Extraction { get; set; }

    /// <summary>Plain-English reasons for <see cref="CaptureStatusConstants.NeedsReview"/>. Replace the whole list to change it.</summary>
    [Required]
    public List<string> ReviewReasons { get; set; } = [];

    /// <summary>
    /// The reasons the capture last went to review, word for word as the phone shows them. Unlike <see cref="ReviewReasons"/> a correction does not clear it, so the admin dashboard can still say what went wrong. Empty when the capture never failed. The photo of such a capture is kept for <c>Capture:FailedPhotoDays</c>.
    /// </summary>
    [Required]
    public List<string> ErrorReasons { get; set; } = [];

    /// <summary>The photo's size as the server received it. Null with no photo, and on all but the first capture of a shelf photo, so that a sum counts each upload once.</summary>
    public int? UploadedBytes { get; set; }

    /// <summary>The size of the photo as the server used it: metadata stripped, or for a shelf turned and capped before reading.</summary>
    public int? StoredBytes { get; set; }

    /// <summary>How the photo was taken: single, batch, upload or shelf.</summary>
    [MaxLength(MaxLengthValues.UploadMode)]
    public string? UploadMode { get; set; }

    /// <summary>The contributor had auto verify on when the capture was made.</summary>
    [Required]
    public bool AutoVerify { get; set; }

    /// <summary>Recorded without the contributor looking at it, because nothing about the reading was in doubt.</summary>
    [Required]
    public bool VerifiedAutomatically { get; set; }

    public DateTime? ProcessedAt { get; set; }

    [Required]
    public int Attempts { get; set; }

    /// <summary>The product the barcodes named when the capture was last processed, so that a capture still waiting can show it. Null when the product is new.</summary>
    [Indexed]
    public Guid? MatchedProductId { get; set; }
    public virtual Product? MatchedProduct { get; set; }

    /// <summary>Set once the capture is accepted.</summary>
    public virtual PriceObservation? PriceObservation { get; set; }
}
