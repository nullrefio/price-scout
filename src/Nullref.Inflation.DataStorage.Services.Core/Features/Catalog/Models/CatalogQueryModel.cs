using Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Models;

/// <summary>One page of a catalog sync. With no <see cref="After"/> the sync starts from the beginning.</summary>
public class CatalogQueryModel : AbstractValidatableModel, IModel
{
    public const int DefaultLimit = 1000;
    public const int MaxLimit = 5000;

    /// <summary>The <c>cursor</c> of the previous reply, as it was sent.</summary>
    [AutoTrim]
    public string? After { get; set; }

    /// <summary>At most this many rows; 1000 when left out, at most 5000.</summary>
    public int? Limit { get; set; }

    public override IEnumerable<ValidationResult> Validate(ValidationContext validationContext)
    {
        foreach (var result in base.Validate(validationContext))
        {
            yield return result;
        }

        if (Limit is < 1 or > MaxLimit)
        {
            yield return new ValidationResult($"The limit is from 1 to {MaxLimit}.", [nameof(Limit)]);
        }

        if (!string.IsNullOrEmpty(After) && !CatalogCursor.TryDecode(After, out _))
        {
            yield return new ValidationResult("The cursor is not one this server returned.", [nameof(After)]);
        }
    }
}
