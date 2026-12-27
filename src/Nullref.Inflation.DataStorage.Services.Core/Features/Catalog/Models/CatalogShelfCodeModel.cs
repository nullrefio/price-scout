namespace Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Models;

/// <summary>A shelf code that stands for a product within a scope; match <see cref="ScopeKey"/> to a store's <c>shelfCodeScope</c>.</summary>
[ReadOnly(true)]
public class CatalogShelfCodeModel : AbstractValidatableModel, IModel
{
    [Required, MaxLength(DbEntity.ShelfCode.MaxLengthValues.Code)]
    public string Code { get; internal set; } = string.Empty;

    [Required, MaxLength(DbEntity.ShelfCode.MaxLengthValues.ScopeKey)]
    public string ScopeKey { get; internal set; } = string.Empty;

    [Required, MaxLength(DbEntity.Product.MaxLengthValues.Gtin)]
    public string Gtin { get; internal set; } = string.Empty;

    [Required]
    public Guid ProductId { get; internal set; }
}
