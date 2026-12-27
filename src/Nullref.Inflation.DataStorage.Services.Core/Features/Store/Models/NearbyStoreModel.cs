namespace Nullref.Inflation.DataStorage.Services.Core.Features.Store.Models;

[ReadOnly(true)]
public class NearbyStoreModel : AbstractValidatableModel, IModel
{
    [Required]
    public Guid StoreId { get; internal set; }

    [Required, MaxLength(DbEntity.Store.MaxLengthValues.Name)]
    public string Name { get; internal set; } = string.Empty;

    [MaxLength(DbEntity.Store.MaxLengthValues.Chain)]
    public string? Chain { get; internal set; }

    [Required, MaxLength(DbEntity.Store.MaxLengthValues.City)]
    public string City { get; internal set; } = string.Empty;

    /// <summary>Street and house number, when a source gave one.</summary>
    [MaxLength(DbEntity.Store.MaxLengthValues.Address)]
    public string? Address { get; internal set; }

    [MaxLength(DbEntity.Store.MaxLengthValues.PostalCode)]
    public string? PostalCode { get; internal set; }

    [MaxLength(DbEntity.Store.MaxLengthValues.State)]
    public string? State { get; internal set; }

    [MaxLength(DbEntity.Store.MaxLengthValues.Region)]
    public string? Region { get; internal set; }

    [Required, MaxLength(DbEntity.Store.MaxLengthValues.CountryCode)]
    public string CountryCode { get; internal set; } = string.Empty;

    /// <summary>The scope the store's shelf codes belong to; matches <c>scopeKey</c> in the shelf-code catalog.</summary>
    [Required, MaxLength(DbEntity.ShelfCode.MaxLengthValues.ScopeKey)]
    public string ShelfCodeScope { get; internal set; } = string.Empty;

    /// <summary>The chain's shelf tags print the product's own barcode.</summary>
    [Required]
    public bool TagBarcodeIsProductCode { get; internal set; }

    /// <summary>Set when the phone may look a tag's item number up on the shop's site; matches <c>scopeKey</c> in the code-bridge catalog.</summary>
    [MaxLength(DbEntity.ShelfCode.MaxLengthValues.ScopeKey)]
    public string? CodeLookupScope { get; internal set; }

    /// <summary>Scans received for this store, as of the last daily count. The app orders remembered stores by it offline and never shows it.</summary>
    [Required]
    public int ScanCount { get; internal set; }

    [Required]
    public double DistanceMetres { get; internal set; }
}
