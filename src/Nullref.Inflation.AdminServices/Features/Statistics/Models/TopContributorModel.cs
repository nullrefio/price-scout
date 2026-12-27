namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

[ReadOnly(true)]
public class TopContributorModel : AbstractValidatableModel, IModel
{
    /// <summary>A pseudonymous device id. There is no name or email.</summary>
    [Required]
    public Guid ContributorId { get; internal set; }

    [Required]
    public bool IsBlocked { get; internal set; }

    [Required]
    public int Captures { get; internal set; }

    [Required]
    public int Accepted { get; internal set; }

    [Required]
    public int NeedsReview { get; internal set; }

    [Required, LocalDateTimeRange]
    public LocalDateTime LastCaptureAt { get; internal set; }
}
