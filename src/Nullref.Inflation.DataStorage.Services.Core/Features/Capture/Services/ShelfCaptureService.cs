using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;

public interface IShelfCaptureService
{
    /// <param name="photo">A JPEG of a shelf with its price tags.</param>
    Task<ShelfResultModel> CreateShelf(ShelfCreateModel model, byte[] photo);
}

/// <summary>A photo of a shelf: each price tag in it becomes a capture, decided the same way as a photo of one tag.</summary>
[ScopedLifetime]
public class ShelfCaptureService : ServiceBase, IShelfCaptureService
{
    private const int HardMaxTags = 50;

    private readonly ILabelExtractor _extractor;
    private readonly CaptureSettings _settings;

    private readonly TagBarcodeSettings _tags;
    private readonly ICaptureProcessorService _processor;

    public ShelfCaptureService(IServiceConfiguration serviceConfiguration, ILabelExtractor extractor, ICaptureProcessorService processor, CaptureSettings? settings = null, TagBarcodeSettings? tags = null)
        : base(serviceConfiguration)
    {
        _tags = tags ?? new TagBarcodeSettings();
        _extractor = extractor.ThrowIfArgumentNull();
        _processor = processor.ThrowIfArgumentNull();
        _settings = settings ?? new CaptureSettings();
    }

    public async Task<ShelfResultModel> CreateShelf(ShelfCreateModel model, byte[] photo)
    {
        model.Validate();
        var contributorId = await GetCallerContributorId();
        var maxTags = Math.Clamp(_settings.ShelfMaxTags, 1, HardMaxTags);
        var ids = Enumerable.Range(0, maxTags).Select(i => TagReader.CaptureId(model.ClientRequestId, i)).ToList();

        // A repeat returns what the first attempt made, without reading the photo again. The crops are not kept, so they are not sent twice.
        var earlier = await _context.Capture.AsNoTracking().WithCaptureIncludes()
            .Where(x => x.ContributorId == contributorId && ids.Contains(x.ClientCaptureId))
            .ToListAsync();
        if (earlier.Count > 0)
        {
            var trust = await TagTrust.Load(_context, _tags);
            return new ShelfResultModel { Items = [.. earlier.Select(x => new ShelfItemModel { Capture = x.ToModel(trust) })] };
        }

        if (photo.Length == 0 || photo.Length > CaptureService.PhotoMaxBytes)
        {
            throw new ShelfException(ShelfException.PhotoTooLarge, 413, "Send a photo of at most 25 MB.");
        }

        var store = await _context.Store.FirstOrDefaultAsync(x => x.Id == model.StoreId)
            ?? throw new RequestValidationException(nameof(model.StoreId), "The store is not known.");

        using var image = ShelfImage.Open(photo, ShelfImage.EdgeSetting(_settings.ShelfMaxImageEdge))
            ?? throw new ShelfException(ShelfException.PhotoUnreadable, 422, "The photo is not a readable image. Take another one.");

        var resized = image.ModelJpeg();
        AiCallSubject.Set(contributorId, null, model.ClientRequestId);
        // Logged before the reading: a photo that yields nothing has still used the bandwidth.
        _logger.LogInformation("Photo received: {UploadedBytes} bytes, {StoredBytes} stored, mode {UploadMode}, request {ClientRequestId}", photo.Length, resized.Length, UploadModes.Shelf, model.ClientRequestId);

        var answer = await ReadEachTag(image, resized, maxTags, model.ClientRequestId) ?? await _extractor.ExtractShelf(resized, maxTags);
        if (answer is not { Status: LabelExtractionStatus.Succeeded, Tags: { } tags })
        {
            throw Failure(answer);
        }

        var readable = tags.Select(x => (Tag: x, Read: x.Label.Fit()))
            .Where(x => x.Tag.Legibility != "unreadable" && x.Read.Price > 0)
            .ToList();
        if (readable.Count == 0)
        {
            throw new ShelfException(ShelfException.NoTags, 422, tags.Count == 0
                ? "No price tags were found in this photo. Move closer so the tags are sharp."
                : $"{tags.Count} {(tags.Count == 1 ? "tag was" : "tags were")} seen, but no price could be read. Move closer so the tags are sharp.");
        }

        var result = new ShelfResultModel
        {
            // The reader is asked for no more than this many, so a full answer may have left some out.
            TagLimit = tags.Count >= maxTags ? maxTags : null,
            SkippedUnreadable = tags.Count - readable.Count,
            SkippedOverLimit = Math.Max(0, readable.Count - maxTags),
        };

        foreach (var ((tag, read), index) in readable.Take(maxTags).Select((x, i) => (x, i)))
        {
            if (tag.Legibility == "partial")
            {
                read.Confidence = Doubted();
            }

            var capture = new DbEntity.Capture
            {
                UploadedBytes = index == 0 ? photo.Length : null,
                StoredBytes = index == 0 ? resized.Length : null,
                UploadMode = UploadModes.Shelf,
                ContributorId = contributorId,
                ClientCaptureId = ids[index],
                StoreId = store.Id,
                Store = store,
                ObservedAt = DateTime.SpecifyKind(model.ObservedAt.ToDateTimeUnspecified(), DateTimeKind.Utc),
                UtcOffsetMinutes = model.UtcOffsetMinutes,
                Extraction = read,
            };
            await _context.AssignScanSession(capture);
            _context.Capture.Add(capture);
            // The same barcodes, product and status a photo of this one tag would get.
            await _processor.Decide(capture, read);
            await _context.SaveChangesAsync();
            result.Items.Add(new ShelfItemModel { Capture = capture.ToModel(await TagTrust.Load(_context, _tags)), TagImage = image.Crop(tag.Box) });
        }

        return result;
    }

    /// <summary>Each found tag read by itself. Null when no tags were found, so that the photo is read whole instead.</summary>
    private async Task<ShelfExtractionResult?> ReadEachTag(ShelfImage image, byte[] resized, int maxTags, Guid requestId)
    {
        var boxes = await _extractor.LocateTags(resized, maxTags);
        var reads = await TagReader.Read(_extractor, image, boxes);
        if (reads.Count == 0)
        {
            return null;
        }

        var failed = reads.Count(x => x.Result.Status != LabelExtractionStatus.Succeeded);
        _logger.LogInformation("Shelf read tag by tag: {Tags} tags, {Failed} not read, request {ClientRequestId}", reads.Count, failed, requestId);
        if (failed == reads.Count)
        {
            return ShelfExtractionResult.Failed(ShelfFailure.Unavailable);
        }

        // One that could not be read is counted with the unreadable tags.
        return new ShelfExtractionResult(LabelExtractionStatus.Succeeded, [.. reads.Select(x => new ShelfTag(x.Result.Extraction ?? new(), x.Box, x.Result.Extraction is null ? "unreadable" : "clear"))]);
    }

    private static ShelfException Failure(ShelfExtractionResult answer) => answer.Failure switch
    {
        _ when answer.Status == LabelExtractionStatus.NotConfigured
            => new(ShelfException.ReadingUnavailable, 503, "Automatic label reading is not set up on the server, so a shelf cannot be read."),
        ShelfFailure.TimedOut => new(ShelfException.ReadingTimedOut, 504, "Reading the shelf took too long. Try again in a minute, or photograph fewer tags."),
        ShelfFailure.Unavailable => new(ShelfException.ReadingUnavailable, 503, "The label reader is not available right now. Try again in a minute."),
        ShelfFailure.TooMany => new(ShelfException.TooManyTags, 422, "There were too many tags to read at once. Photograph fewer tags at a time."),
        _ => new(ShelfException.ReadingUnusable, 502, "The server could not make sense of the reading of this photo. Try again, or photograph one tag at a time."),
    };



    private static DbEntity.ExtractionConfidence Doubted() => new()
    {
        NameRaw = "low",
        NameEn = "low",
        Brand = "low",
        Quantity = "low",
        Unit = "low",
        Price = "low",
        CurrencyCode = "low",
    };
}
