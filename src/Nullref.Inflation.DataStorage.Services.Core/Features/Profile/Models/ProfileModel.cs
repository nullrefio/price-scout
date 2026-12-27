namespace Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Models;

/// <summary>What the caller's own account holds. A contributor is pseudonymous, so this is dates and counts only.</summary>
[ReadOnly(true)]
public class ProfileModel : AbstractValidatableModel, IModel
{
    [Required]
    public Guid ContributorId { get; internal set; }

    [Required, LocalDateTimeRange]
    public LocalDateTime SignedUpAt { get; internal set; }

    /// <summary>Every capture the server has received from the caller, whatever its status.</summary>
    [Required]
    public int CaptureCount { get; internal set; }

    [Required]
    public int AcceptedCount { get; internal set; }

    [Required]
    public int NeedsReviewCount { get; internal set; }

    [Required]
    public int PendingCount { get; internal set; }

    /// <summary>Distinct products the caller has a price data point for.</summary>
    [Required]
    public int ProductCount { get; internal set; }

    /// <summary>Distinct stores the caller has sent a capture from.</summary>
    [Required]
    public int StoreCount { get; internal set; }

    [Required]
    public int SessionCount { get; internal set; }

    /// <summary>The captures that belong to a session, which the average is taken over.</summary>
    [Required]
    public int SessionScanCount { get; internal set; }

    /// <summary>First to last scan, summed over the sessions.</summary>
    [Required]
    public int ScanningMinutes { get; internal set; }

    [Required]
    public int ScansThisWeek { get; internal set; }

    /// <summary>Weeks in a row with at least one scan.</summary>
    [Required]
    public int WeekStreak { get; internal set; }
}
