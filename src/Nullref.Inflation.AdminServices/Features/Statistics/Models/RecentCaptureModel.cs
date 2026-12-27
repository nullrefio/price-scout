namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>One capture (one scan) as the capture log shows it: what arrived, what it weighed, what was found in it and what reading it cost.</summary>
[ReadOnly(true)]
public class RecentCaptureModel : AbstractValidatableModel, IModel
{
    [Required]
    public Guid CaptureId { get; internal set; }

    /// <summary>When the server received it. UTC.</summary>
    [Required]
    [LocalDateTimeRange]
    public LocalDateTime ReceivedAt { get; internal set; }

    /// <summary>The device, which is a pseudonymous contributor: no name or email.</summary>
    [Required]
    public Guid ContributorId { get; internal set; }

    [Required]
    public bool IsBlocked { get; internal set; }

    [Required, MaxLength(DbEntity.Store.MaxLengthValues.Name)]
    public string StoreName { get; internal set; } = string.Empty;

    [MaxLength(DbEntity.Store.MaxLengthValues.Chain)]
    public string? Chain { get; internal set; }

    [Required, MaxLength(DbEntity.Store.MaxLengthValues.City)]
    public string City { get; internal set; } = string.Empty;

    [Required, MaxLength(DbEntity.Store.MaxLengthValues.CountryCode)]
    public string CountryCode { get; internal set; } = string.Empty;

    [Required, MaxLength(100)]
    public string Status { get; internal set; } = string.Empty;

    /// <summary>Single, batch, upload or shelf. Null on an old capture or one without a photo.</summary>
    [MaxLength(DbEntity.Capture.MaxLengthValues.UploadMode)]
    public string? UploadMode { get; internal set; }

    [Required]
    public int Attempts { get; internal set; }

    /// <summary>A photo was uploaded with this capture. A shelf photo counts once, on its first capture.</summary>
    [Required]
    public bool HasPhoto { get; internal set; }

    /// <summary>What the phone sent. Null with no photo of its own.</summary>
    public int? UploadedBytes { get; internal set; }

    /// <summary>What the server kept or sent on, after stripping and any resizing.</summary>
    public int? StoredBytes { get; internal set; }

    /// <summary>The image as the model received it, from the first model call. Null when no call was logged.</summary>
    public int? ImageBytes { get; internal set; }

    public int? ImageWidth { get; internal set; }

    public int? ImageHeight { get; internal set; }

    /// <summary>The shelf-tag barcode as read.</summary>
    [MaxLength(DbEntity.Capture.MaxLengthValues.ScannedBarcode)]
    public string? ScannedBarcode { get; internal set; }

    /// <summary>The verified product code.</summary>
    [MaxLength(DbEntity.Capture.MaxLengthValues.ProductGtin)]
    public string? ProductGtin { get; internal set; }

    /// <summary>Barcodes the phone decoded in the photo.</summary>
    [Required]
    public int DetectedBarcodes { get; internal set; }

    /// <summary>Barcode numbers the label reader saw printed as digits.</summary>
    [Required]
    public int PrintedBarcodes { get; internal set; }

    /// <summary>The shop's own printed numbers the label reader found.</summary>
    [Required]
    public int ShelfCodes { get; internal set; }

    [MaxLength(DbEntity.Capture.MaxLengthValues.NameRaw)]
    public string? ProductName { get; internal set; }

    public decimal? Price { get; internal set; }

    [MaxLength(DbEntity.Capture.MaxLengthValues.CurrencyCode)]
    public string? CurrencyCode { get; internal set; }

    /// <summary>Model calls logged for this capture.</summary>
    [Required]
    public int AiCalls { get; internal set; }

    /// <summary>The provider and model of the first call, such as <c>OpenRouter / qwen/qwen4-35b-a3b</c>.</summary>
    [MaxLength(300)]
    public string? AiModel { get; internal set; }

    /// <summary>US dollars, summed over the calls whose provider reports a cost. Null when none did.</summary>
    public decimal? ReportedCostUsd { get; internal set; }

    public long? InputTokens { get; internal set; }

    public long? OutputTokens { get; internal set; }

    /// <summary>The time the model calls took together.</summary>
    public int? AiDurationMs { get; internal set; }

    /// <summary>The outcome of the first call that did not succeed, otherwise Succeeded. Null when no call was logged.</summary>
    [MaxLength(100)]
    public string? AiOutcome { get; internal set; }
}
