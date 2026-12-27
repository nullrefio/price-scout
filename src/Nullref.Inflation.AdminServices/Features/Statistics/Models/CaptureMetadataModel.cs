namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>What the phone reported about how it sent each capture, for the captures of the range.</summary>
[ReadOnly(true)]
public class CaptureMetadataModel : AbstractValidatableModel, IModel
{
    /// <summary>Photos uploaded, by the phone's upload mode (blank when it sent none).</summary>
    public List<CountModel> ByUploadMode { get; internal set; } = [];

    [Required]
    public int WithUploadSize { get; internal set; }

    [Required]
    public double AverageUploadedBytes { get; internal set; }

    [Required]
    public double AverageStoredBytes { get; internal set; }

    /// <summary>The contributor had Auto verify on when the capture was sent.</summary>
    [Required]
    public int AutoVerify { get; internal set; }

    /// <summary>The server accepted the capture without the contributor pressing Verify.</summary>
    [Required]
    public int VerifiedAutomatically { get; internal set; }

    /// <summary>The phone's scan and the barcode read from the photo disagreed.</summary>
    [Required]
    public int BarcodesDiffered { get; internal set; }

    [Required]
    public int WithDetectedBarcodes { get; internal set; }

    [Required]
    public int WithDeposit { get; internal set; }

    /// <summary>The server matched an existing product before review.</summary>
    [Required]
    public int WithMatchedProduct { get; internal set; }
}
