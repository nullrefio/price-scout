namespace Nullref.Inflation.DataStorage.Services.Core.Features.Product.Models;

public class PriceTrendQueryModel : AbstractValidatableModel, IModel
{
    [AutoTrim, MaxLength(DbEntity.Store.MaxLengthValues.CountryCode)]
    public string? CountryCode { get; set; }

    [AutoTrim, MaxLength(DbEntity.Store.MaxLengthValues.Region)]
    public string? Region { get; set; }

    /// <summary>A state, or else a region, as <c>GET price-summary</c> names it.</summary>
    [AutoTrim, MaxLength(DbEntity.Store.MaxLengthValues.State)]
    public string? Area { get; set; }

    [AutoTrim, MaxLength(DbEntity.Store.MaxLengthValues.City)]
    public string? City { get; set; }
}
