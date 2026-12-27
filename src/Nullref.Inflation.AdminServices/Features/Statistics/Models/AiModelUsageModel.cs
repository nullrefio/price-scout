namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>The calls to one model of one provider.</summary>
[ReadOnly(true)]
public class AiModelUsageModel : AbstractValidatableModel, IModel
{
    [Required]
    public string Provider { get; internal set; } = string.Empty;

    [Required]
    public string Model { get; internal set; } = string.Empty;

    [Required]
    public int Calls { get; internal set; }

    [Required]
    public int Unsuccessful { get; internal set; }

    [Required]
    public long InputTokens { get; internal set; }

    [Required]
    public long OutputTokens { get; internal set; }

    [Required]
    public decimal ReportedCostUsd { get; internal set; }

    [Required]
    public int CallsWithCost { get; internal set; }

    [Required]
    public double AverageDurationMs { get; internal set; }
}
