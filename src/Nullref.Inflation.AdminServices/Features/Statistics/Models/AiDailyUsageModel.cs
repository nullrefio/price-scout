namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>Model calls that started on one UTC day.</summary>
[ReadOnly(true)]
public class AiDailyUsageModel : AbstractValidatableModel, IModel
{
    [Required, LocalDateRange]
    public LocalDate Date { get; internal set; }

    [Required]
    public int Calls { get; internal set; }

    [Required]
    public decimal ReportedCostUsd { get; internal set; }

    [Required]
    public long Tokens { get; internal set; }
}
