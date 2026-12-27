namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>Price data points of one country, region or city.</summary>
[ReadOnly(true)]
public class GeoCountModel : AbstractValidatableModel, IModel
{
    [Required, MaxLength(DbEntity.Store.MaxLengthValues.CountryCode)]
    public string CountryCode { get; internal set; } = string.Empty;

    /// <summary>The region or city. Null for a country row, and for stores with no region recorded.</summary>
    [MaxLength(DbEntity.Store.MaxLengthValues.City)]
    public string? Name { get; internal set; }

    [Required]
    public int Observations { get; internal set; }

    [Required]
    public int Stores { get; internal set; }

    [Required]
    public int Contributors { get; internal set; }
}
