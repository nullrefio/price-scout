namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>A count with its change.</summary>
[ReadOnly(true)]
public class MetricModel : AbstractValidatableModel, IModel
{
    [Required]
    public int Total { get; internal set; }

    /// <summary>Added in the range; with no range, the same as the total.</summary>
    [Required]
    public int Current { get; internal set; }

    /// <summary>Added in the range of the same length just before. Null with no range.</summary>
    public int? Previous { get; internal set; }
}
