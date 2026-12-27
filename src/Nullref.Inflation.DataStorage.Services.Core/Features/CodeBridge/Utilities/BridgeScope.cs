using Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Utilities;

/// <summary>The listed chain a store belongs to, and the scope its codes are kept under.</summary>
/// <param name="Chain">The configured name, which <see cref="CodeLookupSettings.Normalize"/> takes.</param>
public sealed record BridgeScope(string Chain, string ScopeKey)
{
    /// <summary>One scope for all of a chain's formats: "Walmart Supercenter" and "Walmart Neighborhood Market" share their item numbers.</summary>
    public static BridgeScope? For(CodeLookupSettings settings, DbEntity.Store store)
        => settings.Find(store.Chain, store.Name, store.CountryCode) is { } rule
            ? new BridgeScope(rule.Chain, ShelfCodes.ScopeKey(store.Id, store.CountryCode, rule.Chain))
            : null;

    /// <summary>The scope when a phone may look codes up on the shop's site, otherwise null.</summary>
    public static string? Lookup(CodeLookupSettings settings, DbEntity.Store store)
        => settings.Enabled && For(settings, store) is { } scope ? scope.ScopeKey : null;

    /// <summary>The distinct codes of this chain among the numbers printed on a tag.</summary>
    public List<string> Codes(IEnumerable<string>? printed)
        => printed?.Select(x => CodeLookupSettings.Normalize(Chain, x)).OfType<string>().Distinct(StringComparer.Ordinal).ToList() ?? [];
}
