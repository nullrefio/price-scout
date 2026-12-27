namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;

public class CaptureCreateModel : CaptureFieldsModel
{
    [Required]
    public Guid ClientCaptureId { get; set; }

    [Required]
    public Guid StoreId { get; set; }

    /// <summary>UTC.</summary>
    [Required, LocalDateTimeRange]
    public LocalDateTime ObservedAt { get; set; }

    [Required, Range(-840, 840)]
    public int UtcOffsetMinutes { get; set; }

    /// <summary>Every barcode the phone decoded in the photo, as a JSON array of value, format, left, top, width and height.</summary>
    [MaxLength(MaxDetectedBarcodesLength)]
    public string? DetectedBarcodes { get; set; }

    /// <summary>single, batch or upload.</summary>
    public string? UploadMode { get; set; }

    /// <summary>Record the price without asking when nothing about the reading is in doubt.</summary>
    public bool AutoVerify { get; set; }

    public const int MaxDetectedBarcodesLength = 4000;
}
