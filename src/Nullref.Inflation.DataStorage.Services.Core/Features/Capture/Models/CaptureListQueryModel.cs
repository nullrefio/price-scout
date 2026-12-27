namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;

/// <summary>The caller's own captures. There is no contributor filter: it comes from the token.</summary>
public class CaptureListQueryModel : PagingCriteriaModel, IModel, IValidatableObject
{
    public const int MaxPageSize = 100;

    [EnumDataType(typeof(CaptureStatusConstants))]
    public CaptureStatusConstants? Status { get; set; }

    public IEnumerable<ValidationResult> Validate(ValidationContext validationContext)
    {
        if (PageNumber < 1)
        {
            yield return new ValidationResult("The page number starts at 1.", [nameof(PageNumber)]);
        }

        if (PageSize is < 1 or > MaxPageSize)
        {
            yield return new ValidationResult($"The page size is from 1 to {MaxPageSize}.", [nameof(PageSize)]);
        }
    }
}
