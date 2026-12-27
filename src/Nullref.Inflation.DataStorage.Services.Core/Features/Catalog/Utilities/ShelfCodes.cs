namespace Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Utilities;

/// <summary>Where a shelf code means a product, and the form it is stored in. The only place the scope key is computed; the phone reads it from the store models.</summary>
public static class ShelfCodes
{
    public const string ChainPrefix = "chain:";
    public const string StorePrefix = "store:";

    /// <summary><c>chain:{CountryCode}:{CHAIN}</c> when the store has a chain, otherwise <c>store:{StoreId}</c>. Chains reuse their internal codes in every store, but not across countries or chains.</summary>
    public static string ScopeKey(Guid storeId, string countryCode, string? chain)
        => string.IsNullOrWhiteSpace(chain)
            ? $"{StorePrefix}{storeId:D}"
            : $"{ChainPrefix}{countryCode.Trim().ToUpperInvariant()}:{chain.Trim().ToUpperInvariant()}";

    public static string ScopeKey(this DbEntity.Store store) => ScopeKey(store.Id, store.CountryCode, store.Chain);

    /// <summary>The 14-digit GTIN form when the code has a valid GTIN check digit, so that <c>50457403</c> and <c>0000050457403</c> match; otherwise the code as scanned, trimmed.</summary>
    public static string Normalize(string code)
        => Gtin.IsValid(code) && Gtin.TryNormalize(code, out var gtin) ? gtin : code.Trim();

    /// <summary>A new link for <paramref name="store"/>'s scope, with the scope's parts kept for reading.</summary>
    public static DbEntity.ShelfCode NewLink(DbEntity.Store store, string code, Guid productId)
    {
        var hasChain = !string.IsNullOrWhiteSpace(store.Chain);
        return new DbEntity.ShelfCode
        {
            Code = code,
            ScopeKey = store.ScopeKey(),
            ProductId = productId,
            CountryCode = store.CountryCode.ToUpperInvariant(),
            Chain = hasChain ? store.Chain!.Trim().ToUpperInvariant() : null,
            StoreId = hasChain ? null : store.Id,
            ConfirmationCount = 1,
        };
    }
}
