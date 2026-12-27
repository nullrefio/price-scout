namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>The range a dashboard view covers.</summary>
public class StatisticsQueryModel : AbstractValidatableModel, IModel
{
    public const int MaxDays = 3660;

    /// <summary>How many days, today included, in UTC. Without it, everything.</summary>
    [Range(1, MaxDays)]
    public int? Days { get; set; }
}
