namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

/// <summary>The scan sessions of one store.</summary>
[ReadOnly(true)]
public class SessionStoreModel : AbstractValidatableModel, IModel
{
    [Required]
    public Guid StoreId { get; internal set; }

    [Required, MaxLength(DbEntity.Store.MaxLengthValues.Name)]
    public string Name { get; internal set; } = string.Empty;

    [MaxLength(DbEntity.Store.MaxLengthValues.Chain)]
    public string? Chain { get; internal set; }

    [Required, MaxLength(DbEntity.Store.MaxLengthValues.City)]
    public string City { get; internal set; } = string.Empty;

    [Required, MaxLength(DbEntity.Store.MaxLengthValues.CountryCode)]
    public string CountryCode { get; internal set; } = string.Empty;

    [Required]
    public int Sessions { get; internal set; }

    [Required]
    public int Scans { get; internal set; }
}
