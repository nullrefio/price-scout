namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

[ReadOnly(true)]
public class ActivityModel : AbstractValidatableModel, IModel
{
    /// <summary>One per day, oldest first, days with nothing included.</summary>
    public List<DailyActivityModel> Items { get; internal set; } = [];
}
