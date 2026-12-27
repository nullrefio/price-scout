namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>What the label-reading model calls of the range used and cost, from the ai_call table.</summary>
[ReadOnly(true)]
public class AiUsageModel : AbstractValidatableModel, IModel
{
    [Required]
    public int Calls { get; internal set; }

    /// <summary>Calls whose outcome was not Succeeded (refused, unusable, failed or cancelled). Their tokens may still be charged.</summary>
    [Required]
    public int Unsuccessful { get; internal set; }

    /// <summary>Different photos or shelf requests read, by the id the phone gave them.</summary>
    [Required]
    public int Photos { get; internal set; }

    [Required]
    public long InputTokens { get; internal set; }

    [Required]
    public long OutputTokens { get; internal set; }

    [Required]
    public long ReasoningTokens { get; internal set; }

    [Required]
    public long CacheReadTokens { get; internal set; }

    /// <summary>US dollars, summed over the calls whose provider reports a cost (OpenRouter). The other providers have to be priced from the token counts.</summary>
    [Required]
    public decimal ReportedCostUsd { get; internal set; }

    /// <summary>How many calls the cost sum covers.</summary>
    [Required]
    public int CallsWithCost { get; internal set; }

    [Required]
    public double AverageDurationMs { get; internal set; }

    /// <summary>The total size of the images sent, in bytes.</summary>
    [Required]
    public long ImageBytes { get; internal set; }

    /// <summary>The contributors who uploaded the most photo bytes in the range, by captures created in it.</summary>
    public List<UploadLeaderModel> TopUploaders { get; internal set; } = [];

    public List<AiModelUsageModel> ByModel { get; internal set; } = [];

    public List<CountModel> ByOperation { get; internal set; } = [];

    public List<CountModel> ByOutcome { get; internal set; } = [];

    /// <summary>One entry per UTC day with at least one call.</summary>
    public List<AiDailyUsageModel> Daily { get; internal set; } = [];
}
