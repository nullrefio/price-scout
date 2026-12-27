namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

[ReadOnly(true)]
public class BreakdownModel : AbstractValidatableModel, IModel
{
    public List<GeoCountModel> ByCountry { get; internal set; } = [];

    public List<GeoCountModel> ByRegion { get; internal set; } = [];

    public List<GeoCountModel> ByCity { get; internal set; } = [];

    public List<CountModel> ByCurrency { get; internal set; } = [];

    public List<CountModel> ByPriceType { get; internal set; } = [];

    public List<TopStoreModel> TopStores { get; internal set; } = [];

    public List<TopContributorModel> TopContributors { get; internal set; } = [];
}
