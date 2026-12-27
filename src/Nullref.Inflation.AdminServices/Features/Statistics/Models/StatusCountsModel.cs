namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

[ReadOnly(true)]
public class StatusCountsModel : AbstractValidatableModel, IModel
{
    [Required]
    public int Accepted { get; internal set; }

    [Required]
    public int NeedsReview { get; internal set; }

    [Required]
    public int Rejected { get; internal set; }

    [Required]
    public int Pending { get; internal set; }
}
