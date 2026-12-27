namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>The latest captures, newest first, with totals over those rows only.</summary>
[ReadOnly(true)]
public class RecentCapturesModel : AbstractValidatableModel, IModel
{
    [Required]
    public int Count { get; internal set; }

    /// <summary>Captures that came with a photo of their own.</summary>
    [Required]
    public int Photos { get; internal set; }

    [Required]
    public long UploadedBytes { get; internal set; }

    [Required]
    public long StoredBytes { get; internal set; }

    [Required]
    public int AiCalls { get; internal set; }

    /// <summary>Summed over the calls whose provider reports a cost (OpenRouter).</summary>
    [Required]
    public decimal ReportedCostUsd { get; internal set; }

    /// <summary>How many calls the cost sum covers.</summary>
    [Required]
    public int CallsWithCost { get; internal set; }

    [Required]
    public int Contributors { get; internal set; }

    public List<RecentCaptureModel> Items { get; internal set; } = [];
}
