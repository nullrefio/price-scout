using Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

/// <summary>Whether a store's tags are trusted to print the product's barcode: its chain is configured, or enough verified captures have shown it.</summary>
public sealed class TagTrust
{
    private readonly TagBarcodeSettings _settings;
    private readonly HashSet<string> _learned;

    private TagTrust(TagBarcodeSettings settings, IEnumerable<string> learned)
    {
        _settings = settings;
        _learned = new HashSet<string>(learned, StringComparer.Ordinal);
    }

    public bool IsTrusted(DbEntity.Store store)
        => _settings.IsVerified(store.Chain, store.Name, store.CountryCode) || _learned.Contains(store.ScopeKey());

    public static async Task<TagTrust> Load(DataContext context, TagBarcodeSettings settings)
        => new(settings, await context.TagBarcodeEvidence.AsNoTracking().Where(x => x.TrustedAt != null).Select(x => x.ScopeKey).ToListAsync());

    /// <summary>Counts one verified capture for the store's chain, and grants or withdraws trust. The caller saves.</summary>
    public static async Task Record(DataContext context, TagBarcodeSettings settings, DbEntity.Store store, Guid contributorId, bool matched, DateTime at)
    {
        var scopeKey = store.ScopeKey();
        var row = await context.TagBarcodeEvidence.FirstOrDefaultAsync(x => x.ScopeKey == scopeKey);
        if (row is null)
        {
            var chain = store.Chain?.Trim();
            row = new DbEntity.TagBarcodeEvidence
            {
                ScopeKey = scopeKey,
                Chain = string.IsNullOrEmpty(chain) ? null : chain.ToUpperInvariant(),
                CountryCode = store.CountryCode,
            };
            context.TagBarcodeEvidence.Add(row);
        }

        if (matched)
        {
            row.Matches++;
        }
        else
        {
            row.Mismatches++;
        }

        if (!row.ContributorIds.Contains(contributorId))
        {
            row.ContributorIds = [.. row.ContributorIds, contributorId];
        }

        row.Contributors = row.ContributorIds.Count;
        row.LastEvidenceAt = at;
        row.TrustedAt = settings.AutoTrust.IsMet(row.Matches, row.Mismatches, row.Contributors) ? row.TrustedAt ?? at : null;
    }

    /// <summary>The line Verify shows about the store's tags, or null when there is nothing to say yet.</summary>
    public static async Task<string?> Describe(DataContext context, TagBarcodeSettings settings, DbEntity.Store store)
    {
        var name = string.IsNullOrWhiteSpace(store.Chain) ? store.Name : store.Chain.Trim();
        if ((await Load(context, settings)).IsTrusted(store))
        {
            return $"{name}: tag barcodes are trusted as the product's.";
        }

        var scopeKey = store.ScopeKey();
        var row = await context.TagBarcodeEvidence.AsNoTracking().FirstOrDefaultAsync(x => x.ScopeKey == scopeKey);
        if (row is null)
        {
            return null;
        }

        var line = $"{name}: tag barcode matched the product ({row.Matches} of {settings.AutoTrust.MatchesNeeded} needed)";
        return row.Mismatches == 0 ? line + "." : $"{line}, differed {row.Mismatches}.";
    }
}
