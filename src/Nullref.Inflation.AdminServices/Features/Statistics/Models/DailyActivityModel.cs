namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>What one UTC day added.</summary>
[ReadOnly(true)]
public class DailyActivityModel : AbstractValidatableModel, IModel
{
    [Required, LocalDateRange]
    public LocalDate Date { get; internal set; }

    [Required]
    public int Registrations { get; internal set; }

    [Required]
    public int CapturesAccepted { get; internal set; }

    [Required]
    public int CapturesNeedsReview { get; internal set; }

    [Required]
    public int CapturesRejected { get; internal set; }

    [Required]
    public int CapturesPending { get; internal set; }

    [Required]
    public int Products { get; internal set; }

    /// <summary>By the day the price was seen, not the day it arrived.</summary>
    [Required]
    public int Observations { get; internal set; }

    [Required]
    public int UserStores { get; internal set; }

    /// <summary>Scan sessions that started on this day.</summary>
    [Required]
    public int Sessions { get; internal set; }
}
