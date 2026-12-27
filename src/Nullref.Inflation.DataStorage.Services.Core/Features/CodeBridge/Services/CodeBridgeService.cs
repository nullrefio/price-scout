using Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Services;

public interface ICodeBridgeService
{
    [CommandMethod]
    Task<CodeBridgeModel> Report(CodeBridgeReportModel model);
}

/// <summary>
/// Takes what a phone read on a shop's page. It is one phone's word about a page the server never sees, so a capture it identifies is always held for the person, and a package scan replaces it.
/// </summary>
[ScopedLifetime]
public class CodeBridgeService : ServiceBase, ICodeBridgeService
{
    private const string ItemPath = "https://www.walmart.com/ip/";

    private readonly CodeLookupSettings _settings;

    public CodeBridgeService(IServiceConfiguration serviceConfiguration, CodeLookupSettings? settings = null)
        : base(serviceConfiguration)
    {
        _settings = settings ?? new CodeLookupSettings();
    }

    public async Task<CodeBridgeModel> Report(CodeBridgeReportModel model)
    {
        model.Validate();
        var contributorId = await GetCallerContributorId();
        var store = await _context.Store.AsNoTracking().FirstOrDefaultAsync(x => x.Id == model.StoreId)
            ?? throw new RequestValidationException(nameof(model.StoreId), "The store is not known.");
        if (BridgeScope.Lookup(_settings, store) is not { } scopeKey)
        {
            throw new RequestValidationException(nameof(model.StoreId), "Codes are not looked up for this store.");
        }

        var scope = BridgeScope.For(_settings, store)!;
        var isTarget = string.Equals(scope.Chain, CodeLookupSettings.Target, StringComparison.OrdinalIgnoreCase);
        var code = CodeLookupSettings.Normalize(scope.Chain, model.Code)
            ?? throw new RequestValidationException(nameof(model.Code), isTarget ? "This is not a DPCI." : "This is not an item number.");
        if (!EvidenceIsTheItem(model.Evidence, code, isTarget))
        {
            throw new RequestValidationException(nameof(model.Evidence), "The page is not this item's.");
        }

        string? gtin = null;
        if (!string.IsNullOrEmpty(model.Gtin) && !(Gtin.IsProductCode(model.Gtin) && Gtin.TryNormalize(model.Gtin, out gtin)))
        {
            throw new RequestValidationException(nameof(model.Gtin), "This is not a product barcode.");
        }

        // A code is reported only for a capture of the caller's own at this store.
        var capture = await _context.Capture.FirstOrDefaultAsync(x => x.ContributorId == contributorId && x.ClientCaptureId == model.ClientCaptureId && x.StoreId == store.Id)
            ?? throw new EntityNotFoundException(nameof(_context.Capture));

        var row = await _context.CodeBridge.FirstOrDefaultAsync(x => x.ScopeKey == scopeKey && x.Code == code);
        var stale = row is { Gtin: null } && row.FetchedAt < CurrentDate.AddDays(-_settings.RetryNotFoundDays);
        if (row is null)
        {
            row = new DbEntity.CodeBridge { ScopeKey = scopeKey, Code = code };
            _context.CodeBridge.Add(row);
        }
        else if (!(row.Gtin is null && (gtin is not null || stale)))
        {
            // What is already known stands.
            return ToModel(row);
        }

        row.Gtin = gtin;
        row.Source = isTarget ? CodeBridgeSourceConstants.TargetPage : CodeBridgeSourceConstants.WalmartPage;
        row.Evidence = model.Evidence;
        row.FetchedAt = CurrentDate;
        ReadAgain(capture, gtin, scope.Chain, code);

        try
        {
            await _context.SaveChangesAsync();
        }
        catch (DbUpdateException)
        {
            // Two phones reporting the same new code at once: the first to be saved wins.
            _context.ChangeTracker.Clear();
            var winner = await _context.CodeBridge.AsNoTracking().FirstOrDefaultAsync(x => x.ScopeKey == scopeKey && x.Code == code);
            if (winner is null)
            {
                throw;
            }

            return ToModel(winner);
        }

        return ToModel(row);
    }

    /// <summary>
    /// The evidence must be this item's own page or listing. A Walmart item page's canonical address ends with the item; a Target search's listing identifier is the DPCI as printed beside the TCIN.
    /// </summary>
    private static bool EvidenceIsTheItem(string evidence, string code, bool isTarget)
    {
        if (isTarget)
        {
            var printed = $"{code[..3]}-{code.Substring(3, 2)}-{code[5..]}";
            var rest = evidence.StartsWith(printed + "-", StringComparison.Ordinal) ? evidence[(printed.Length + 1)..] : null;
            return rest is { Length: >= 6 and <= 12 } && rest.All(char.IsAsciiDigit);
        }

        return evidence.StartsWith(ItemPath, StringComparison.Ordinal) && evidence.TrimEnd('/').EndsWith("/" + code, StringComparison.Ordinal);
    }

    /// <summary>
    /// The report often arrives after the photo was read. A capture the person has not entered anything into is decided again from the same reading, which now finds the UPC. A pending one has not been decided yet. The code is compared as the tag printed it, for the chain's form.
    /// </summary>
    private static void ReadAgain(DbEntity.Capture capture, string? gtin, string chain, string code)
    {
        if (gtin is null
            || capture.Status is not (CaptureStatusConstants.NeedsReview or CaptureStatusConstants.AwaitingVerification)
            || capture.Extraction?.ShelfCodes?.Any(x => CodeLookupSettings.Normalize(chain, x) == code) is not true
            || capture.ProductBarcode is not null || capture.Price is not null || capture.NameEn is not null || capture.NameRaw is not null)
        {
            return;
        }

        capture.Status = CaptureStatusConstants.Pending;
        capture.ReviewReasons = [];
        capture.ProcessedAt = null;
        capture.Attempts = 0;
    }

    private static CodeBridgeModel ToModel(DbEntity.CodeBridge row) => new()
    {
        ScopeKey = row.ScopeKey,
        Code = row.Code,
        Gtin = row.Gtin,
        Source = row.Source,
        FetchedAt = row.FetchedAt,
    };
}
