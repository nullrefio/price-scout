namespace Nullref.Inflation.DataStorage.Services.Core.Features.Store.Models;

public class StoreCreateModel : AbstractValidatableModel, IModel
{
    [Required, AutoTrim, MaxLength(DbEntity.Store.MaxLengthValues.Name)]
    public string Name { get; set; } = string.Empty;

    [AutoTrim, MaxLength(DbEntity.Store.MaxLengthValues.Chain)]
    public string? Chain { get; set; }

    [Required, Range(-90d, 90d)]
    public double? Latitude { get; set; }

    [Required, Range(-180d, 180d)]
    public double? Longitude { get; set; }

    [Required, AutoTrim, MaxLength(DbEntity.Store.MaxLengthValues.CountryCode)]
    public string CountryCode { get; set; } = string.Empty;

    [AutoTrim, MaxLength(DbEntity.Store.MaxLengthValues.State)]
    public string? State { get; set; }

    [AutoTrim, MaxLength(DbEntity.Store.MaxLengthValues.Region)]
    public string? Region { get; set; }

    [Required, AutoTrim, MaxLength(DbEntity.Store.MaxLengthValues.City)]
    public string City { get; set; } = string.Empty;

    public override IEnumerable<ValidationResult> Validate(ValidationContext validationContext)
    {
        foreach (var result in base.Validate(validationContext))
        {
            yield return result;
        }

        if (!string.IsNullOrWhiteSpace(CountryCode) && !IsoCodes.IsCountry(CountryCode.Trim()))
        {
            yield return new ValidationResult($"{CountryCode} is not an ISO 3166-1 alpha-2 country code.", [nameof(CountryCode)]);
        }
    }
}
