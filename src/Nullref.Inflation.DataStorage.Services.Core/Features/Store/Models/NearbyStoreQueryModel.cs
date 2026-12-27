namespace Nullref.Inflation.DataStorage.Services.Core.Features.Store.Models;

/// <summary>Where the caller is. Sent in a body so that the position stays out of request logs.</summary>
public class NearbyStoreQueryModel : AbstractValidatableModel, IModel, IValidatableObject
{
    /// <summary>Required unless <see cref="Anywhere"/>.</summary>
    [Range(-90d, 90d)]
    public double? Latitude { get; set; }

    /// <summary>Required unless <see cref="Anywhere"/>.</summary>
    [Range(-180d, 180d)]
    public double? Longitude { get; set; }

    /// <summary>How far to look. <see cref="DefaultRadiusMetres"/> when omitted.</summary>
    [Range(1, MaxRadiusMetres)]
    public int? RadiusMetres { get; set; }

    /// <summary>Keeps only the stores whose name contains this, ignoring case.</summary>
    [MaxLength(DbEntity.Store.MaxLengthValues.Name)]
    public string? Search { get; set; }

    /// <summary>Puts the most scanned stores first, then the nearest. Nearest first when omitted.</summary>
    public bool MostScannedFirst { get; set; }

    /// <summary>
    /// Ignores position and radius and finds stores by text alone (a debugging aid for stores away from the caller). <see cref="Search"/> is then required and read as <c>name, city, state or country, country</c>, such as <c>walmart, cairo, ga</c>; see <see cref="StoreTextSearch"/>.
    /// </summary>
    public bool Anywhere { get; set; }

    public override IEnumerable<ValidationResult> Validate(ValidationContext validationContext)
    {
        if (Anywhere)
        {
            if (string.IsNullOrWhiteSpace(Search))
            {
                yield return new ValidationResult("Search is required when looking anywhere.", [nameof(Search)]);
            }

            yield break;
        }

        if (Latitude is null)
        {
            yield return new ValidationResult("The Latitude field is required.", [nameof(Latitude)]);
        }

        if (Longitude is null)
        {
            yield return new ValidationResult("The Longitude field is required.", [nameof(Longitude)]);
        }
    }

    public const int DefaultRadiusMetres = 1000;
    public const int MaxRadiusMetres = 50_000;
}
