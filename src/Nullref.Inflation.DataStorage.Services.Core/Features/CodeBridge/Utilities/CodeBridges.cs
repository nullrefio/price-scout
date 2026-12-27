namespace Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Utilities;

public static class CodeBridges
{
    /// <summary>The one UPC the tag's codes are tied to, or null when there is none or they disagree.</summary>
    public static async Task<DbEntity.CodeBridge?> Find(DataContext context, CodeLookupSettings settings, DbEntity.Store store, DbEntity.CaptureExtraction? read)
    {
        if (BridgeScope.For(settings, store) is not { } scope || scope.Codes(read?.ShelfCodes) is not { Count: > 0 } codes)
        {
            return null;
        }

        var rows = await context.CodeBridge.AsNoTracking()
            .Where(x => x.ScopeKey == scope.ScopeKey && codes.Contains(x.Code) && x.Gtin != null)
            .ToListAsync();
        // A page read while lookups are switched off is not trusted.
        rows.RemoveAll(x => x.Source is CodeBridgeSourceConstants.WalmartPage or CodeBridgeSourceConstants.TargetPage && !settings.Enabled);
        return rows.Select(x => x.Gtin).Distinct().Count() == 1
            ? rows.OrderBy(x => x.Source).First()
            : null;
    }

    /// <summary>
    /// Keeps what an accepted capture shows: its one shop code beside the product's barcode. It replaces what a web page said; an earlier package scan is never re-pointed. The caller saves.
    /// </summary>
    public static async Task Learn(DataContext context, CodeLookupSettings settings, DbEntity.Store store, DbEntity.CaptureExtraction? read, string? productBarcode, DateTime at)
    {
        if (BridgeScope.For(settings, store) is not { } scope || scope.Codes(read?.ShelfCodes) is not [var code]
            || !Gtin.IsProductCode(productBarcode) || !Gtin.TryNormalize(productBarcode, out var gtin))
        {
            return;
        }

        var row = await context.CodeBridge.FirstOrDefaultAsync(x => x.ScopeKey == scope.ScopeKey && x.Code == code);
        if (row is { Source: CodeBridgeSourceConstants.PackageScan })
        {
            return;
        }

        if (row is null)
        {
            row = new DbEntity.CodeBridge { ScopeKey = scope.ScopeKey, Code = code };
            context.CodeBridge.Add(row);
        }

        row.Gtin = gtin;
        row.Source = CodeBridgeSourceConstants.PackageScan;
        row.Evidence = null;
        row.FetchedAt = at;
    }
}
