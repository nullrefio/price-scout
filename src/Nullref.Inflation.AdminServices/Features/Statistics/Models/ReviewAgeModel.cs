namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>The review queue by how long ago each capture arrived.</summary>
[ReadOnly(true)]
public class ReviewAgeModel : AbstractValidatableModel, IModel
{
    [Required]
    public int UnderOneDay { get; internal set; }

    [Required]
    public int OneToSevenDays { get; internal set; }

    [Required]
    public int SevenToThirtyDays { get; internal set; }

    [Required]
    public int OverThirtyDays { get; internal set; }
}
