namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>Catalog size and data quality, over everything.</summary>
[ReadOnly(true)]
public class CatalogStatsModel : AbstractValidatableModel, IModel
{
    [Required]
    public ProductStatsModel Products { get; internal set; } = new();

    [Required]
    public ShelfCodeStatsModel ShelfCodes { get; internal set; } = new();

    [Required]
    public StoreStatsModel Stores { get; internal set; } = new();

    [Required]
    public int CapturesWithPhoto { get; internal set; }

    [Required]
    public CodeLookupStatsModel CodeLookup { get; internal set; } = new();
}
