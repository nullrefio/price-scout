namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>The headline numbers.</summary>
[ReadOnly(true)]
public class SummaryModel : AbstractValidatableModel, IModel
{
    [Required, LocalDateTimeRange]
    public LocalDateTime AsOf { get; internal set; }

    [Required]
    public RegistrationStatsModel Registrations { get; internal set; } = new();

    [Required]
    public MetricModel Captures { get; internal set; } = new();

    [Required]
    public MetricModel Products { get; internal set; } = new();

    [Required]
    public MetricModel Observations { get; internal set; } = new();

    [Required]
    public MetricModel Stores { get; internal set; } = new();

    /// <summary>Stores a person added in the app, not imported ones.</summary>
    [Required]
    public MetricModel UserStores { get; internal set; } = new();

    /// <summary>Contributors with at least one capture in the range.</summary>
    /// <summary>Scan sessions, by the time of their first scan.</summary>
    [Required]
    public MetricModel Sessions { get; internal set; } = new();

    [Required]
    public int ActiveContributors { get; internal set; }

    public int? PreviousActiveContributors { get; internal set; }

    [Required]
    public int AwaitingReview { get; internal set; }

    [Required]
    public int Pending { get; internal set; }

    [LocalDateTimeRange]
    public LocalDateTime? OldestAwaitingReview { get; internal set; }

    [LocalDateTimeRange]
    public LocalDateTime? OldestPending { get; internal set; }
}
