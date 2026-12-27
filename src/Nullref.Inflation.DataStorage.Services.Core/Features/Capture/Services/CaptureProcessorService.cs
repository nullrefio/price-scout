using Nullref.Inflation.DataStorage.Services.Core.Features.Kroger.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Kroger.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Utilities;
using System.Globalization;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Photo.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;

public interface ICaptureProcessorService
{
    /// <summary>The pending captures that are due, oldest first.</summary>
    Task<List<Guid>> GetDue();

    /// <summary>Extracts, merges, validates and then holds or accepts one pending capture. Use a new scope for each capture, so that a failure leaves nothing tracked behind.</summary>
    Task Process(Guid captureId, CancellationToken cancellationToken = default);

    /// <summary>Gives a capture whose label has been read its barcodes, product and status. The caller saves it.</summary>
    Task Decide(DbEntity.Capture capture, DbEntity.CaptureExtraction? read, string? photoProblem = null, CancellationToken cancellationToken = default);

    /// <summary>Deletes photos older than <see cref="CaptureProcessorService.PhotoMaxAge"/>. A capture that was still waiting for its photo goes to review. Returns how many photos were deleted.</summary>
    Task<int> PurgeOldPhotos(CancellationToken cancellationToken = default);
}

/// <summary>Runs outside any request, so it has no caller and is not exposed to controllers.</summary>
[ScopedLifetime]
public class CaptureProcessorService : ServiceBase, ICaptureProcessorService
{
    public const int MaxAttempts = 3;
    /// <summary>A tag whose cut is smaller than this is drawn at <see cref="EnlargedTagEdge"/> for its second reading.</summary>
    private const int SmallTagEdge = 1000;
    private const int EnlargedTagEdge = 1400;
    /// <summary>The cut of each tag split from one photo, by its reading: the other captures have no photo to cut it from again.</summary>
    private readonly Dictionary<DbEntity.CaptureExtraction, byte[]> _cuts = new(ReferenceEqualityComparer.Instance);
    public const int BatchSize = 20;
    public static readonly TimeSpan PhotoMaxAge = TimeSpan.FromHours(1);
    internal const string PhotoPurgedReason = "The photo was removed before it could be read. Enter the details and send it again.";
    public static readonly TimeSpan RetryDelay = TimeSpan.FromSeconds(30);

    private const string GaveUpReason = "The capture could not be processed. Correct it and send it again.";

    private readonly ILabelExtractor _extractor;
    private readonly IPhotoStorage _photos;
    private readonly bool _autoAccept;
    private readonly TimeSpan _failedPhotoAge;
    private readonly int _maxTags;
    private readonly int _maxImageEdge;
    private readonly TagBarcodeSettings _tags;
    private readonly CodeLookupSettings _codes;
    private readonly KrogerSettings _krogerSettings;
    private readonly IKrogerProducts? _kroger;

    public CaptureProcessorService(IServiceConfiguration serviceConfiguration, ILabelExtractor extractor, IPhotoStorage photos, CaptureSettings? settings = null, TagBarcodeSettings? tags = null, CodeLookupSettings? codes = null, KrogerSettings? krogerSettings = null, IKrogerProducts? kroger = null)
        : base(serviceConfiguration)
    {
        _extractor = extractor.ThrowIfArgumentNull();
        _photos = photos.ThrowIfArgumentNull();
        _autoAccept = settings?.AutoAccept ?? false;
        _failedPhotoAge = TimeSpan.FromDays(Math.Clamp((settings ?? new CaptureSettings()).FailedPhotoDays, 0, 3650));
        _maxTags = Math.Clamp((settings ?? new CaptureSettings()).ShelfMaxTags, 1, 50);
        _maxImageEdge = ShelfImage.EdgeSetting((settings ?? new CaptureSettings()).ShelfMaxImageEdge);
        _tags = tags ?? new TagBarcodeSettings();
        _codes = codes ?? new CodeLookupSettings();
        _krogerSettings = krogerSettings ?? new KrogerSettings();
        _kroger = kroger;
    }

    public async Task<List<Guid>> GetDue()
    {
        var retryBefore = CurrentDate - RetryDelay;
        return await _context.Capture.AsNoTracking()
            .Where(x => x.Status == CaptureStatusConstants.Pending && (x.Attempts == 0 || x.ModifiedTimestamp < retryBefore))
            .OrderBy(x => x.CreatedTimestamp)
            .Select(x => x.Id)
            .Take(BatchSize)
            .ToListAsync();
    }

    public async Task Process(Guid captureId, CancellationToken cancellationToken = default)
    {
        var capture = await _context.Capture.FirstOrDefaultAsync(x => x.Id == captureId && x.Status == CaptureStatusConstants.Pending, cancellationToken);
        if (capture is null)
        {
            return;
        }

        if (capture.Attempts >= MaxAttempts)
        {
            _logger.LogWarning("Capture {CaptureId} failed {Attempts} times and needs review", capture.Id, capture.Attempts);
            Review(capture, [GaveUpReason]);
            await Finish(capture, cancellationToken);
            return;
        }

        // Saved before the work, so an attempt that crashes or fails to save still counts.
        capture.Attempts++;
        await _context.SaveChangesAsync(cancellationToken);
        AiCallSubject.Set(capture.ContributorId, capture.Id, capture.ClientCaptureId);

        var read = capture.Extraction;
        string? photoProblem = null;
        // A correction has no photo left to read.
        if (read is null && capture.PhotoPath is not null && capture.ProcessedAt is null)
        {
            read = await SplitTags(capture, cancellationToken);
        }

        if (read is null && capture.PhotoPath is not null && capture.ProcessedAt is null)
        {
            var result = await Read(capture.PhotoPath, cancellationToken);
            if (result is { Status: LabelExtractionStatus.Succeeded, Extraction: not null })
            {
                read = result.Extraction.Fit();
                capture.Extraction = read;
            }
            else if (result.IsTransient && capture.Attempts < MaxAttempts)
            {
                return;
            }
            else
            {
                if (result.Status == LabelExtractionStatus.NotConfigured)
                {
                    _logger.LogWarning("Label reading is not set up: {Detail}", result.Detail);
                    var detail = result.Detail is null ? string.Empty : $" ({result.Detail})";
                    photoProblem = $"Automatic label reading is not set up{detail}, so enter the details.";
                }
                else
                {
                    photoProblem = "The photo could not be read, so enter the details.";
                }
            }
        }

        await Decide(capture, read, photoProblem, cancellationToken);
        await Finish(capture, cancellationToken);
    }

    /// <summary>
    /// A photo may hold one price tag or many, and nobody says which. With two or more that can be read, this capture takes the first and each other one becomes a capture of its own. Returns the first tag's reading, or null to read the photo whole.
    /// </summary>
    private async Task<DbEntity.CaptureExtraction?> SplitTags(DbEntity.Capture capture, CancellationToken cancellationToken)
    {
        // What the person typed is about one item.
        if (capture.Price is not null || capture.NameEn is not null || capture.NameRaw is not null || await _photos.Read(capture.PhotoPath!) is not { } photo)
        {
            return null;
        }

        using var image = ShelfImage.Open(photo, _maxImageEdge);
        if (image is null)
        {
            return null;
        }

        var boxes = await _extractor.LocateTags(image.ModelJpeg(), _maxTags, cancellationToken);
        _logger.LogInformation("Capture {CaptureId}: {Codes} barcodes from the phone, {Found} tags located", capture.Id, capture.DetectedBarcodes?.Count ?? 0, boxes.Count);
        if (boxes.Count < 2)
        {
            return null;
        }

        var tags = new List<DbEntity.CaptureExtraction>();
        foreach (var (box, result) in await TagReader.Read(_extractor, image, boxes))
        {
            if (result.Extraction?.Fit() is { Price: > 0 } tag)
            {
                tags.Add(tag);
                tag.PhotoBox = box is null ? null : new DbEntity.TagPosition { X = box.X, Y = box.Y, Width = box.Width, Height = box.Height };
                if (image.Enlarged(box, SmallTagEdge, EnlargedTagEdge) is { } cut)
                {
                    _cuts[tag] = cut;
                }
            }
        }
        _logger.LogInformation("Capture {CaptureId}: {Found} tags found, {Read} read", capture.Id, boxes.Count, tags.Count);
        if (tags.Count < 2)
        {
            // Read whole instead, but what stands on one of the other tags is still not the product's barcode.
            DropOtherTagsCodes(capture, boxes, image);
            return null;
        }

        // Codes the phone saw cannot be told apart by tag: each keeps only those printed on it.
        var detected = capture.DetectedBarcodes;
        capture.ScannedBarcode = null;
        capture.ProductBarcode = null;
        for (var index = 1; index < tags.Count; index++)
        {
            var id = TagReader.CaptureId(capture.ClientCaptureId, index);
            if (await _context.Capture.AnyAsync(x => x.ContributorId == capture.ContributorId && x.ClientCaptureId == id, cancellationToken))
            {
                continue;
            }

            var read = tags[index];
            read.PhotoOf = capture.ClientCaptureId;
            var other = new DbEntity.Capture
            {
                ContributorId = capture.ContributorId,
                ClientCaptureId = id,
                StoreId = capture.StoreId,
                ObservedAt = capture.ObservedAt,
                UtcOffsetMinutes = capture.UtcOffsetMinutes,
                UploadMode = capture.UploadMode,
                AutoVerify = capture.AutoVerify,
                DetectedBarcodes = Printed(detected, read),
                Extraction = read,
            };
            await _context.AssignScanSession(other);
            _context.Capture.Add(other);
            await Decide(other, read, cancellationToken: cancellationToken);
            await _context.SaveChangesAsync(cancellationToken);
        }

        capture.DetectedBarcodes = Printed(detected, tags[0]);
        capture.Extraction = tags[0];
        return tags[0];
    }

    /// <summary>
    /// A barcode the phone took for the package's that lies inside a located price tag belongs to that tag. The phone's positions are pixels of the upright photo.
    /// </summary>
    private static void DropOtherTagsCodes(DbEntity.Capture capture, IReadOnlyList<TagBox> boxes, ShelfImage image)
    {
        if (capture.ProductBarcode is not { } package || package == capture.ScannedBarcode
            || capture.DetectedBarcodes?.Where(x => x.Value == package).ToList() is not { Count: > 0 } seen)
        {
            return;
        }

        bool OnATag(DbEntity.DetectedBarcode code)
        {
            var x = (code.Left + code.Width / 2) / image.SourceWidth;
            var y = (code.Top + code.Height / 2) / image.SourceHeight;
            return boxes.Any(box => x >= box.X && x <= box.X + box.Width && y >= box.Y && y <= box.Y + box.Height);
        }

        if (seen.All(x => x.Width > 0 && OnATag(x)))
        {
            capture.ProductBarcode = null;
            // Not to be picked again as the second code in the photo.
            capture.DetectedBarcodes = [.. capture.DetectedBarcodes.Where(x => x.Value != package)];
        }
    }

    private static List<DbEntity.DetectedBarcode>? Printed(List<DbEntity.DetectedBarcode>? detected, DbEntity.CaptureExtraction read)
        => detected?.Where(x => read.PrintedBarcodes?.Any(y => y.Value == x.Value) == true).ToList() is { Count: > 0 } on ? on : null;

    public async Task Decide(DbEntity.Capture capture, DbEntity.CaptureExtraction? read, string? photoProblem = null, CancellationToken cancellationToken = default)
    {
        var store = await _context.Store.AsNoTracking().FirstAsync(x => x.Id == capture.StoreId, cancellationToken);
        if (capture.ProcessedAt is null)
        {
            ReadBarcodes(capture, read);
        }

        var tagCode = (await TagTrust.Load(_context, _tags)).IsTrusted(store) && capture.ScannedBarcode is { } scanned && Gtin.IsProductCode(scanned) ? scanned : null;
        var productBarcode = capture.ProductBarcode ?? tagCode ?? await KnownCandidate(read, cancellationToken);
        var bridge = productBarcode is null ? await CodeBridges.Find(_context, _codes, store, read) : null;
        productBarcode ??= bridge?.Gtin;
        var fromTag = productBarcode is null ? await TagUpc(capture, read, store, cancellationToken) : null;
        productBarcode ??= fromTag;
        // Nobody has checked what a phone read on a web page, or whether a tag's number was read right, so the person does.
        var fromPage = bridge?.Source is CodeBridgeSourceConstants.WalmartPage or CodeBridgeSourceConstants.TargetPage && capture.ProcessedAt is null;
        fromPage |= fromTag is not null && capture.ProcessedAt is null;
        var shelfCode = CaptureEvaluation.ShelfCode(capture, read);
        var disagree = ProductIdentity.Disagree(shelfCode, productBarcode);
        capture.BarcodesDiffered |= disagree;
        // Once the person has sent both again, their choice stands: the product's own barcode, and the tag's code is left alone.
        var chosen = disagree && capture.ProcessedAt is not null;
        var identity = await Identify(productBarcode, chosen ? null : shelfCode, store, cancellationToken);
        if (disagree && !chosen)
        {
            identity.Reasons.Add(ProductIdentity.BarcodesDiffer(shelfCode!, productBarcode!));
        }

        var evaluation = CaptureEvaluation.Evaluate(capture, read, identity, store.CountryCode, isCorrection: capture.ProcessedAt is not null);
        if (evaluation.Reasons.Count == 0 && capture.ProcessedAt is null)
        {
            await CheckAgainstUsualPrice(evaluation, identity, store, cancellationToken);
        }

        capture.MatchedProductId = identity.Product?.Id;
        capture.ProductGtin = identity.VerifiedGtin;
        if (evaluation.Reasons.Count > 0)
        {
            Review(capture, photoProblem is null ? evaluation.Reasons : [photoProblem, .. evaluation.Reasons]);
        }
        else if (fromPage || (!_autoAccept && capture.ProcessedAt is null && !VerifiesItself(capture, read, identity, evaluation)))
        {
            // The contributor's Verify sends it back with ProcessedAt set, and it is accepted then.
            Hold(capture);
        }
        else
        {
            // Only a person who looked says something about the chain's barcodes.
            var verified = capture.ProcessedAt is not null;
            Accept(capture, read, store, identity, evaluation);
            // Only a barcode from the product itself teaches a shop code.
            await CodeBridges.Learn(_context, _codes, store, read, capture.ProductBarcode, CurrentDate);
            if (verified)
            {
                await RecordEvidence(capture, store);
            }
        }
    }

    private bool VerifiesItself(DbEntity.Capture capture, DbEntity.CaptureExtraction? read, ProductIdentity identity, CaptureEvaluation evaluation)
    {
        if (!capture.AutoVerify)
        {
            return false;
        }

        var doubts = AutoVerification.Doubts(capture, read, identity, evaluation);
        capture.VerifiedAutomatically = doubts.Count == 0;
        _logger.LogInformation("Capture {CaptureId}: auto verify {Outcome} {Doubts}", capture.Id, capture.VerifiedAutomatically ? "saved it" : "held it for", string.Join(", ", doubts));
        return capture.VerifiedAutomatically;
    }

    /// <summary>
    /// The label reader sometimes returns the digits of the tag's barcode as several short shop codes (<c>000112</c>, <c>677973</c> for <c>5 000112 677973</c>). When nothing else names a product code for the tag or the package, the joined digits are taken as the tag's printed barcode if they pass the barcode rules, or if exactly one product in the catalog ends with them (the digit the tag prints outside the bars is often the one left out). Like every number only the reader saw, it is left for the person to check.
    /// </summary>
    private async Task RebuildSplitCode(DbEntity.Capture capture, DbEntity.CaptureExtraction? read, CancellationToken cancellationToken)
    {
        if (read?.ShelfCodes is not { Count: >= 2 } groups)
        {
            return;
        }

        var (tag, package) = BarcodeReading.Resolve(capture.ScannedBarcode, capture.ProductBarcode, capture.DetectedBarcodes, read.PrintedBarcodes);
        if (Gtin.IsProductCode(tag) || Gtin.IsProductCode(package))
        {
            return;
        }

        string? found = null;
        foreach (var joined in BarcodeReading.Joined(groups))
        {
            if (Gtin.IsProductCode(joined))
            {
                found = joined;
                break;
            }

            if (joined.Length >= 12)
            {
                var known = await _context.Product.AsNoTracking().Where(x => x.Gtin.EndsWith(joined)).Select(x => x.Gtin).Take(2).ToListAsync(cancellationToken);
                if (known is [var only] && Gtin.IsProductCode(only))
                {
                    found = only;
                    break;
                }
            }
        }

        if (found is not null)
        {
            read.PrintedBarcodes = [.. read.PrintedBarcodes ?? [], new DbEntity.PrintedBarcode { Value = found, Place = DbEntity.PrintedBarcode.ShelfTag }];
            capture.Extraction = read;
            _logger.LogInformation("Capture {CaptureId}: rebuilt the tag's barcode {Code} from split digits", capture.Id, found);
        }
    }

    /// <summary>Puts each barcode in the photo on the tag or the package, for the person to check.</summary>
    private void ReadBarcodes(DbEntity.Capture capture, DbEntity.CaptureExtraction? read)
    {
        var (tag, package) = BarcodeReading.Resolve(capture.ScannedBarcode, capture.ProductBarcode, capture.DetectedBarcodes, read?.PrintedBarcodes);
        // With nobody to check it, a number only the model read is not used.
        if (_autoAccept)
        {
            var decoded = (string? code) => BarcodeReading.Source(code, capture.DetectedBarcodes, read?.PrintedBarcodes) != BarcodeReading.PrintedDigits;
            tag = decoded(tag) ? tag : capture.ScannedBarcode;
            package = decoded(package) ? package : capture.ProductBarcode;
        }

        capture.ScannedBarcode = tag;
        capture.ProductBarcode = package;
    }

    /// <summary>A capture its contributor verified with a product code on both the tag and the package says something about the chain.</summary>
    private async Task RecordEvidence(DbEntity.Capture capture, DbEntity.Store store)
    {
        if (Gtin.IsProductCode(capture.ScannedBarcode) && Gtin.IsProductCode(capture.ProductBarcode))
        {
            var matched = !capture.BarcodesDiffered && BarcodeReading.Match(capture.ScannedBarcode, capture.ProductBarcode);
            await TagTrust.Record(_context, _tags, store, capture.ContributorId, matched, CurrentDate);
        }
    }

    /// <summary>The code derived from the tag, only when the catalog already has that product. Otherwise it waits for the person.</summary>
    private async Task<string?> KnownCandidate(DbEntity.CaptureExtraction? read, CancellationToken cancellationToken)
    {
        if (read?.CandidateGtin is not { } candidate || !Gtin.TryNormalize(candidate, out var gtin))
        {
            return null;
        }

        return await _context.Product.AnyAsync(x => x.Gtin == gtin, cancellationToken) ? candidate : null;
    }

    /// <summary>
    /// At a Kroger, Publix or Walmart store, the UPC the tag's printed number stands for. It is taken from the tag alone when our catalog knows it, or when a second reading of the tag, cut out
    /// (and enlarged when small), gives the same number. Kroger is asked only when neither is so, and only about its own tags. With one reading that nothing confirms, the number is only offered to the person.
    /// </summary>
    private async Task<string?> TagUpc(DbEntity.Capture capture, DbEntity.CaptureExtraction? read, DbEntity.Store store, CancellationToken cancellationToken)
    {
        var atKroger = _krogerSettings.Covers(store.Chain, store.Name, store.CountryCode);
        Func<IEnumerable<string?>, Dictionary<string, string>> filter;
        if (atKroger)
        {
            filter = KrogerCodes.Candidates;
        }
        else if (PublixCodes.Covers(store.Chain, store.Name, store.CountryCode))
        {
            filter = PublixCodes.Candidates;
        }
        else if (WalmartCodes.Covers(store.Chain, store.Name, store.CountryCode))
        {
            filter = WalmartCodes.Candidates;
        }
        else
        {
            return null;
        }

        var printed = Printed(read);
        var codes = filter(printed);
        // The person is sending back what was found before: nothing is asked again, so an outage cannot drop it.
        if (capture.ProcessedAt is not null && capture.ProductGtin is { } held && (codes.ContainsValue(held) || KrogerCodes.WithCheckDigit(printed).ContainsValue(held)))
        {
            return held;
        }

        List<string?> all = [.. printed, capture.ScannedBarcode];
        if ((await InCatalog(filter(all), cancellationToken) ?? await InCatalog(KrogerCodes.WithCheckDigit(all), cancellationToken)) is { } known)
        {
            return known;
        }

        if (read is null || capture.ProcessedAt is not null)
        {
            return atKroger ? await AtKroger(all, cancellationToken) : null;
        }

        var again = await ReadTagAgain(capture, read, cancellationToken);
        var second = Printed(again);
        var secondCodes = filter(second);
        // A model that cannot make out small digits makes some up, differently each time.
        var found = codes.Values.Intersect(secondCodes.Values).ToList() is [var agreed]
            ? agreed
            : atKroger ? await AtKroger(all, cancellationToken) ?? await AtKroger(second, cancellationToken) : null;
        if (found is not null)
        {
            // Kept, so that sending the capture back finds the same number.
            read.CandidateUpcDigits = secondCodes.FirstOrDefault(x => x.Value == found).Key ?? read.CandidateUpcDigits;
        }
        else if (again is null && codes.Count == 1)
        {
            read.CandidateGtin = codes.Values.First();
        }

        return found;

        static List<string?> Printed(DbEntity.CaptureExtraction? x)
            => [.. x?.ShelfCodes ?? [], x?.CandidateUpcDigits, .. x?.PrintedBarcodes?.Where(y => y.Place == "shelfTag").Select(y => y.Value) ?? []];
    }

    /// <summary>Exactly one of <paramref name="candidates"/> among the products we already have.</summary>
    private async Task<string?> InCatalog(Dictionary<string, string> candidates, CancellationToken cancellationToken)
    {
        if (candidates.Count == 0)
        {
            return null;
        }

        var gtins = candidates.Values.ToList();
        var known = await _context.Product.AsNoTracking().Where(x => gtins.Contains(x.Gtin)).Select(x => x.Gtin).Take(2).ToListAsync(cancellationToken);
        return known.Count == 1 ? known[0] : null;
    }

    /// <summary>The one product Kroger sells under the printed numbers, read without a check digit first.</summary>
    private async Task<string?> AtKroger(List<string?> printed, CancellationToken cancellationToken)
    {
        if (_kroger is null)
        {
            return null;
        }

        foreach (var candidates in new[] { KrogerCodes.Candidates(printed), KrogerCodes.WithCheckDigit(printed) })
        {
            if (candidates.Count > 0 && await _kroger.Existing(candidates.Keys, cancellationToken) is [var id])
            {
                return candidates[id];
            }
        }

        return null;
    }

    /// <summary>The tag behind <paramref name="read"/>, cut out and read again; null when there is no cut from a split, and no photo with exactly one tag.</summary>
    private async Task<DbEntity.CaptureExtraction?> ReadTagAgain(DbEntity.Capture capture, DbEntity.CaptureExtraction read, CancellationToken cancellationToken)
    {
        if (_cuts.TryGetValue(read, out var cut))
        {
            return (await _extractor.Extract(cut, cancellationToken)).Extraction?.Fit();
        }

        if (capture.PhotoPath is null || await _photos.Read(capture.PhotoPath) is not { } photo)
        {
            return null;
        }

        using var image = ShelfImage.Open(photo, _maxImageEdge);
        if (image is null || await _extractor.LocateTags(image.ModelJpeg(), _maxTags, cancellationToken) is not [var box]
            || image.Enlarged(box, SmallTagEdge, EnlargedTagEdge) is not { } tag)
        {
            return null;
        }

        return (await _extractor.Extract(tag, cancellationToken)).Extraction?.Fit();
    }

    public async Task<int> PurgeOldPhotos(CancellationToken cancellationToken = default)
    {
        var expired = await ExpireFailedPhotos(cancellationToken);

        // The photos of failed captures are the admin dashboard's to show until they expire; only those are spared.
        var keep = _failedPhotoAge == TimeSpan.Zero
            ? null
            : (await _context.Capture.AsNoTracking()
                .Where(x => x.PhotoPath != null && x.ErrorReasons.Count > 0)
                .Select(x => x.PhotoPath!)
                .ToListAsync(cancellationToken)).ToHashSet();
        var deleted = _photos.DeleteOlderThan(DateTime.UtcNow - PhotoMaxAge, keep);
        if (deleted.Count == 0)
        {
            return expired;
        }

        _logger.LogWarning("Deleted {Count} photos older than {Age}", deleted.Count, PhotoMaxAge);
        var stranded = await _context.Capture
            .Where(x => x.Status == CaptureStatusConstants.Pending && x.PhotoPath != null && deleted.Contains(x.PhotoPath))
            .ToListAsync(cancellationToken);
        foreach (var capture in stranded)
        {
            Review(capture, [PhotoPurgedReason]);
        }

        await _context.SaveChangesAsync(cancellationToken);
        return deleted.Count + expired;
    }

    /// <summary>Deletes the photo of a failed capture once it is older than <c>Capture:FailedPhotoDays</c>, and clears the path so nothing offers it. The reasons stay.</summary>
    private async Task<int> ExpireFailedPhotos(CancellationToken cancellationToken)
    {
        var before = CurrentDate - _failedPhotoAge;
        var old = await _context.Capture
            .Where(x => x.PhotoPath != null && x.ErrorReasons.Count > 0 && x.Status != CaptureStatusConstants.Pending && (x.ProcessedAt ?? x.ModifiedTimestamp) < before)
            .Take(BatchSize * 10)
            .ToListAsync(cancellationToken);
        foreach (var capture in old)
        {
            try
            {
                _photos.Delete(capture.PhotoPath!);
            }
            catch (Exception exception) when (exception is IOException or UnauthorizedAccessException)
            {
                _logger.LogError(exception, "The kept photo of capture {CaptureId} could not be deleted", capture.Id);
                continue;
            }

            capture.PhotoPath = null;
        }

        if (old.Count > 0)
        {
            await _context.SaveChangesAsync(cancellationToken);
            _logger.LogInformation("Deleted the kept photos of {Count} failed captures older than {Age}", old.Count, _failedPhotoAge);
        }

        return old.Count;
    }

    /// <summary>Saves the outcome, then deletes the photo: it is kept only until the label has been dealt with, or, for a capture that went to review, until the admin dashboard has had its time (<c>Capture:FailedPhotoDays</c>).</summary>
    private async Task Finish(DbEntity.Capture capture, CancellationToken cancellationToken)
    {
        await _context.SaveChangesAsync(cancellationToken);
        if (capture.PhotoPath is null || (capture.Status == CaptureStatusConstants.NeedsReview && _failedPhotoAge > TimeSpan.Zero))
        {
            return;
        }

        try
        {
            _photos.Delete(capture.PhotoPath);
        }
        catch (Exception exception) when (exception is IOException or UnauthorizedAccessException)
        {
            _logger.LogError(exception, "The photo of capture {CaptureId} could not be deleted", capture.Id);
        }
    }

    /// <summary>
    /// A product barcode names the product, and a different shelf code is then checked against the catalog before it may be linked. Without one, the shelf code is tried as a GTIN, then as a shelf code in the store's scope, then as the GTIN of a new product.
    /// </summary>
    private async Task<ProductIdentity> Identify(string? productBarcode, string? shelfCode, DbEntity.Store store, CancellationToken cancellationToken)
    {
        var identity = new ProductIdentity();
        var scopeKey = store.ScopeKey();

        if (!string.IsNullOrEmpty(productBarcode))
        {
            if (!Gtin.IsProductCode(productBarcode) || !Gtin.TryNormalize(productBarcode, out var gtin))
            {
                identity.Reasons.Add(ProductIdentity.InvalidProductBarcode(productBarcode));
                return identity;
            }

            identity.Product = await _context.Product.FirstOrDefaultAsync(x => x.Gtin == gtin, cancellationToken);
            identity.NewGtin = identity.Product is null ? gtin : null;

            var code = string.IsNullOrEmpty(shelfCode) ? null : ShelfCodes.Normalize(shelfCode);
            if (code is null || code == gtin)
            {
                return identity;
            }

            if (await _context.Product.AnyAsync(x => x.Gtin == code, cancellationToken))
            {
                identity.Reasons.Add(ProductIdentity.ShelfCodeIsAnotherProduct);
            }

            var link = await _context.ShelfCode.FirstOrDefaultAsync(x => x.ScopeKey == scopeKey && x.Code == code, cancellationToken);
            if (link is not null && link.ProductId != identity.Product?.Id)
            {
                identity.Reasons.Add(ProductIdentity.LinkedToAnotherProduct(store));
            }

            if (identity.Reasons.Count == 0)
            {
                identity.ShelfCode = code;
                identity.Link = link;
            }

            return identity;
        }

        if (string.IsNullOrEmpty(shelfCode))
        {
            identity.Reasons.Add(ProductIdentity.NoBarcode);
            return identity;
        }

        var normalized = ShelfCodes.Normalize(shelfCode);
        // A shop's own number, even with a good check digit, names nothing outside the shop: only a link can tie it to a product.
        var isGtin = Gtin.IsProductCode(shelfCode);
        if (isGtin)
        {
            identity.Product = await _context.Product.FirstOrDefaultAsync(x => x.Gtin == normalized, cancellationToken);
        }

        identity.Product ??= await _context.ShelfCode
            .Where(x => x.ScopeKey == scopeKey && x.Code == normalized)
            .Select(x => x.Product)
            .FirstOrDefaultAsync(cancellationToken);

        if (identity.Product is null)
        {
            if (isGtin)
            {
                identity.NewGtin = normalized;
            }
            else
            {
                identity.Reasons.Add(ProductIdentity.UnknownShelfCode(shelfCode));
            }
        }

        return identity;
    }

    /// <summary>
    /// Questions a regular price far from the median recorded for the product in the same country and currency. A correction is not questioned: sending it again unchanged confirms it.
    /// </summary>
    private async Task CheckAgainstUsualPrice(CaptureEvaluation evaluation, ProductIdentity identity, DbEntity.Store store, CancellationToken cancellationToken)
    {
        var value = UnitPrice.Calculate(evaluation.Price, evaluation.Quantity, evaluation.Unit);
        if (identity.Product is null || evaluation.PriceType != PriceTypeConstants.Regular || value is null)
        {
            return;
        }

        var productId = identity.Product.Id;
        var since = CurrentDate.AddDays(-PriceStatistics.OutlierWindowDays);
        var recorded = await _context.PriceObservation.AsNoTracking()
            .Where(x => x.ProductId == productId && x.PriceType == PriceTypeConstants.Regular && x.CurrencyCode == evaluation.CurrencyCode && x.Store.CountryCode == store.CountryCode && x.ObservedAt >= since)
            .Select(x => new { x.Price, x.Quantity, x.Unit })
            .ToListAsync(cancellationToken);
        var baseUnit = UnitPrice.BaseUnit(evaluation.Unit);
        var usual = recorded
            .Where(x => UnitPrice.BaseUnit(x.Unit) == baseUnit)
            .Select(x => UnitPrice.Calculate(x.Price, x.Quantity, x.Unit))
            .OfType<decimal>()
            .ToList();
        if (usual.Count < PriceStatistics.OutlierMinimumPrices)
        {
            return;
        }

        var median = PriceStatistics.Median(usual);
        if (value > median * PriceStatistics.OutlierFactor || value * PriceStatistics.OutlierFactor < median)
        {
            evaluation.Reasons.Add(string.Create(CultureInfo.InvariantCulture, $"This is far from the usual price of about {median:0.00} {evaluation.CurrencyCode} per {UnitPrice.Name(baseUnit)}. Check it, and send it again if it is right."));
        }
    }

    private async Task<LabelExtractionResult> Read(string path, CancellationToken cancellationToken)
    {
        var photo = await _photos.Read(path);
        return photo is null
            ? new LabelExtractionResult(LabelExtractionStatus.Failed)
            : await _extractor.Extract(ShelfImage.ForModel(photo), cancellationToken);
    }

    private void Review(DbEntity.Capture capture, List<string> reasons)
    {
        capture.Status = CaptureStatusConstants.NeedsReview;
        capture.ReviewReasons = [.. reasons];
        capture.ErrorReasons = [.. reasons];
        capture.ProcessedAt = CurrentDate;
    }

    /// <summary>
    /// A name the contributor changed wins and is kept. Otherwise the machine translation only fills a gap, so it never replaces a name already there.
    /// </summary>
    private static void SetEnglishName(DbEntity.Product product, string? entered, DbEntity.CaptureExtraction? read)
    {
        // Verify sends back what it was shown, so only a value that is neither the translation nor the product's own is a correction.
        if (entered is not null && entered != read?.NameEn && entered != product.NameEn)
        {
            product.NameEn = entered;
            product.NameEnIsMachine = false;
        }
        else if (product.NameEn is null && read?.NameEn is { } translated)
        {
            product.NameEn = translated;
            product.NameEnIsMachine = true;
        }

        product.NameLanguage ??= read?.NameLanguage;
    }

    private void Hold(DbEntity.Capture capture)
    {
        capture.Status = CaptureStatusConstants.AwaitingVerification;
        capture.ReviewReasons = [];
        capture.ProcessedAt = CurrentDate;
    }

    /// <summary>The product, the shelf-code link and the observation are saved together.</summary>
    private void Accept(DbEntity.Capture capture, DbEntity.CaptureExtraction? read, DbEntity.Store store, ProductIdentity identity, CaptureEvaluation evaluation)
    {
        var product = identity.Product;
        if (product is null)
        {
            product = new DbEntity.Product
            {
                Gtin = identity.NewGtin!,
                Brand = evaluation.Brand,
                NameRaw = evaluation.Name!,
                Quantity = evaluation.Quantity,
                Unit = evaluation.Unit,
                Grade = read?.Grade,
            };
            _context.Product.Add(product);
        }

        SetEnglishName(product, capture.NameEn, read);

        if (identity.Link is not null)
        {
            identity.Link.ConfirmationCount++;
        }
        else if (identity.ShelfCode is not null)
        {
            _context.ShelfCode.Add(ShelfCodes.NewLink(store, identity.ShelfCode, product.Id));
        }

        _context.PriceObservation.Add(new DbEntity.PriceObservation
        {
            CaptureId = capture.Id,
            ProductId = product.Id,
            StoreId = capture.StoreId,
            ContributorId = capture.ContributorId,
            ObservedAt = capture.ObservedAt,
            Price = evaluation.Price,
            DepositAmount = evaluation.DepositAmount,
            CurrencyCode = evaluation.CurrencyCode,
            PriceType = evaluation.PriceType,
            Quantity = evaluation.Quantity,
            Unit = evaluation.Unit,
            UnitPriceLabel = evaluation.UnitPriceLabel,
        });

        capture.Status = CaptureStatusConstants.Accepted;
        capture.ReviewReasons = [];
        capture.ProcessedAt = CurrentDate;
    }
}
