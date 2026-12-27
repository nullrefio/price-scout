namespace Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Models;

[ReadOnly(true)]
public class PriceChangeListModel : AbstractValidatableModel, IModel
{
    [Required]
    public IReadOnlyList<PriceChangeModel> Items { get; internal set; } = [];

    /// <summary>The middle change over the items, or null when there are none.</summary>
    public decimal? MedianChangePercent { get; internal set; }
}
