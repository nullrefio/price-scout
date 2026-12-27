namespace Nullref.Inflation.AdminServices.Features.Statistics.Models;

[ReadOnly(true)]
public class TopStoreModel : AbstractValidatableModel, IModel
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
    public int Observations { get; internal set; }

    [Required]
    public int Contributors { get; internal set; }
}
