namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>Contributor registrations. Days are UTC calendar days and today is still running.</summary>
[ReadOnly(true)]
public class RegistrationStatsModel : AbstractValidatableModel, IModel
{
    [Required]
    public int Total { get; internal set; }

    [Required]
    public int Blocked { get; internal set; }

    [Required]
    public int Today { get; internal set; }

    [Required]
    public int Yesterday { get; internal set; }

    [Required]
    public int Last7Days { get; internal set; }

    [Required]
    public int Previous7Days { get; internal set; }

    [Required]
    public int Last30Days { get; internal set; }

    [Required]
    public int Previous30Days { get; internal set; }
}
