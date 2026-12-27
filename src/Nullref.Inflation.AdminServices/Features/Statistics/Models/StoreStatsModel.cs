namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

[ReadOnly(true)]
public class StoreStatsModel : AbstractValidatableModel, IModel
{
    [Required]
    public int Total { get; internal set; }

    [Required]
    public int WithoutChain { get; internal set; }

    /// <summary>Stores at latitude 0, longitude 0.</summary>
    [Required]
    public int WithoutCoordinates { get; internal set; }

    [Required]
    public int WithoutRegion { get; internal set; }

    [Required]
    public int WithoutPrice { get; internal set; }

    [Required]
    public int WithoutAddress { get; internal set; }

    [Required]
    public int WithoutPostalCode { get; internal set; }

    /// <summary>Stores someone has scanned in (the daily scan count is above 0).</summary>
    [Required]
    public int Scanned { get; internal set; }

    /// <summary>The sum of the stores' scan counts.</summary>
    [Required]
    public long Scans { get; internal set; }

    [Required]
    public int SourceMatches { get; internal set; }

    public List<CountModel> BySource { get; internal set; } = [];

    public List<CountModel> ByCountry { get; internal set; } = [];
}
