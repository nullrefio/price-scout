namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>How the captures of the range were read.</summary>
[ReadOnly(true)]
public class ReadingStatsModel : AbstractValidatableModel, IModel
{
    /// <summary>An extraction is stored for the capture.</summary>
    [Required]
    public int ReadByClaude { get; internal set; }

    /// <summary>A photo was sent and nothing was read from it (yet, or at all).</summary>
    [Required]
    public int PhotoNotRead { get; internal set; }

    /// <summary>No photo: the price was typed, or read on the phone. The server is not told which.</summary>
    [Required]
    public int WithoutPhoto { get; internal set; }

    [Required]
    public int WithShelfCode { get; internal set; }

    [Required]
    public int WithProductBarcode { get; internal set; }

    [Required]
    public int WithBothBarcodes { get; internal set; }

    /// <summary>Took more than one processing attempt.</summary>
    [Required]
    public int Retried { get; internal set; }
}
