using NodaTime;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;

namespace Nullref.Inflation.RestApi.Models;

/// <summary>
/// The multipart body of <c>POST /capture</c>. It lives here because it carries an <see cref="IFormFile"/>. The required values are nullable so that a missing one is reported instead of defaulting.
/// </summary>
public class CaptureCreateFormModel
{
    [Required, FromForm(Name = "clientCaptureId")]
    public Guid? ClientCaptureId { get; set; }

    [Required, FromForm(Name = "storeId")]
    public Guid? StoreId { get; set; }

    /// <summary>UTC, as 2026-12-14T11:05:00.</summary>
    [Required, FromForm(Name = "observedAt")]
    public LocalDateTime? ObservedAt { get; set; }

    [Required, FromForm(Name = "utcOffsetMinutes")]
    public int? UtcOffsetMinutes { get; set; }

    /// <summary>The barcode on the shelf tag.</summary>
    [FromForm(Name = "scannedBarcode")]
    public string? ScannedBarcode { get; set; }

    /// <summary>The manufacturer's barcode on the package.</summary>
    [FromForm(Name = "productBarcode")]
    public string? ProductBarcode { get; set; }

    [FromForm(Name = "price")]
    public decimal? Price { get; set; }

    [FromForm(Name = "currencyCode")]
    public string? CurrencyCode { get; set; }

    [FromForm(Name = "priceType"), EnumDataType(typeof(PriceTypeConstants))]
    public PriceTypeConstants? PriceType { get; set; }

    [FromForm(Name = "name")]
    public string? Name { get; set; }

    [FromForm(Name = "brand")]
    public string? Brand { get; set; }

    [FromForm(Name = "quantity")]
    public decimal? Quantity { get; set; }

    [FromForm(Name = "unit"), EnumDataType(typeof(UnitConstants))]
    public UnitConstants? Unit { get; set; }

    [FromForm(Name = "depositAmount")]
    public decimal? DepositAmount { get; set; }

    [FromForm(Name = "unitPriceLabel")]
    public decimal? UnitPriceLabel { get; set; }

    /// <summary>Every barcode the phone decoded in the photo, as JSON.</summary>
    [FromForm(Name = "detectedBarcodes")]
    public string? DetectedBarcodes { get; set; }

    /// <summary>How the photo was taken: single, batch or upload.</summary>
    [FromForm(Name = "uploadMode")]
    public string? UploadMode { get; set; }

    /// <summary>Record the price without asking when nothing about the reading is in doubt.</summary>
    [FromForm(Name = "autoVerify")]
    public bool AutoVerify { get; set; }

    /// <summary>A JPEG of the shelf label, at most 25 MB. Needed when no barcode was scanned.</summary>
    [FromForm(Name = "photo")]
    public IFormFile? Photo { get; set; }

    /// <summary>The service's model. Its own validation applies the lengths and ranges.</summary>
    public CaptureCreateModel ToModel() => new()
    {
        ClientCaptureId = ClientCaptureId.GetValueOrDefault(),
        StoreId = StoreId.GetValueOrDefault(),
        ObservedAt = ObservedAt.GetValueOrDefault(),
        UtcOffsetMinutes = UtcOffsetMinutes.GetValueOrDefault(),
        ScannedBarcode = ScannedBarcode,
        ProductBarcode = ProductBarcode,
        Price = Price,
        DepositAmount = DepositAmount,
        CurrencyCode = CurrencyCode,
        PriceType = PriceType,
        Name = Name,
        Brand = Brand,
        Quantity = Quantity,
        Unit = Unit,
        UnitPriceLabel = UnitPriceLabel,
        DetectedBarcodes = DetectedBarcodes,
        UploadMode = UploadMode,
        AutoVerify = AutoVerify,
    };
}
