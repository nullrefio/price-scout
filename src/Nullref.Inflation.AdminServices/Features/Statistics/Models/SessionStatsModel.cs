namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>Scan sessions: one visit of a contributor to a store.</summary>
[ReadOnly(true)]
public class SessionStatsModel : AbstractValidatableModel, IModel
{
    /// <summary>Sessions that started in the range.</summary>
    [Required]
    public int Total { get; internal set; }

    /// <summary>Contributors with a session in the range.</summary>
    [Required]
    public int Contributors { get; internal set; }

    /// <summary>The captures of those sessions.</summary>
    [Required]
    public int Scans { get; internal set; }

    /// <summary>Sessions of one capture.</summary>
    [Required]
    public int SingleScan { get; internal set; }

    public decimal? AverageScans { get; internal set; }

    public decimal? MedianScans { get; internal set; }

    /// <summary>First to last scan, over the sessions that lasted longer than an instant: a single scan has no duration.</summary>
    public decimal? AverageDurationSeconds { get; internal set; }

    public decimal? MedianDurationSeconds { get; internal set; }

    /// <summary>Captures of the range received before sessions were recorded.</summary>
    [Required]
    public int CapturesWithoutSession { get; internal set; }

    public List<CountModel> ByScanCount { get; internal set; } = [];

    public List<CountModel> ByDuration { get; internal set; } = [];

    public List<SessionStoreModel> TopStores { get; internal set; } = [];
}
