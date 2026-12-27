using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Photo.Services;

using Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;

public interface ICaptureService
{
    [QueryMethod]
    Task<PaginatedResponseModel<CaptureModel>> Get(CaptureListQueryModel query);

    [QueryMethod("Find")]
    Task<CaptureModel> Get(Guid captureId);

    /// <param name="photo">The JPEG, or an empty array when there is none. Generated commands refuse null arguments.</param>
    [CommandMethod]
    Task<CaptureModel> Create(CaptureCreateModel model, byte[] photo);

    [CommandMethod]
    Task<CaptureModel> Update(Guid captureId, CaptureUpdateModel model);

    [CommandMethod]
    Task Delete(Guid captureId);
}

/// <summary>A contributor's own captures. Another contributor's capture is reported as not found, so that its existence is not revealed.</summary>
[ScopedLifetime]
public class CaptureService : ServiceBase, ICaptureService
{
    public const int PhotoMaxBytes = 25 * 1024 * 1024;

    private readonly IPhotoStorage _photos;

    private readonly TagBarcodeSettings _tags;

    public CaptureService(IServiceConfiguration serviceConfiguration, IPhotoStorage photos, TagBarcodeSettings? tags = null)
        : base(serviceConfiguration)
    {
        _tags = tags ?? new TagBarcodeSettings();
        _photos = photos.ThrowIfArgumentNull();
    }

    public async Task<PaginatedResponseModel<CaptureModel>> Get(CaptureListQueryModel query)
    {
        query.Validate();
        var trust = await Trust();

        return await Own(_userContextService.UserId)
            .AsNoTracking()
            .WithCaptureIncludes()
            .WhereNotNull(query.Status, status => x => x.Status == status)
            .Mapper(query, x => x.ToModel(trust))
            .ApplySort()
            .ToPagedModel();
    }

    public async Task<CaptureModel> Get(Guid captureId)
    {
        var capture = await Own(_userContextService.UserId)
            .AsNoTracking()
            .WithCaptureIncludes()
            .FirstOrDefaultAsync(x => x.Id == captureId);
        if (capture is null)
        {
            throw new EntityNotFoundException(nameof(_context.Capture));
        }

        var model = capture.ToModel(await Trust());
        if (capture.Status is CaptureStatusConstants.NeedsReview or CaptureStatusConstants.AwaitingVerification)
        {
            model.TagBarcodeEvidence = await TagTrust.Describe(_context, _tags, capture.Store);
        }

        if (model.ProductGtin is null && capture.Status is CaptureStatusConstants.NeedsReview or CaptureStatusConstants.AwaitingVerification)
        {
            model.Suggestions = await ProductMatch.Find(_context.Product.AsNoTracking(), model);
        }

        return model;
    }

    /// <summary>A repeat of a <c>ClientCaptureId</c> returns the capture already stored, so a client can retry safely.</summary>
    public async Task<CaptureModel> Create(CaptureCreateModel model, byte[] photo)
    {
        model.Validate();
        var contributorId = await GetCallerContributorId();

        var repeat = await FindByClientId(contributorId, model.ClientCaptureId);
        if (repeat is not null)
        {
            return repeat;
        }

        if (photo.Length == 0 && string.IsNullOrEmpty(model.ScannedBarcode) && string.IsNullOrEmpty(model.ProductBarcode))
        {
            throw new RequestValidationException("Photo", "Send a photo or a scanned barcode.");
        }

        var store = await _context.Store.FirstOrDefaultAsync(x => x.Id == model.StoreId)
            ?? throw new RequestValidationException(nameof(model.StoreId), "The store is not known.");

        var capture = new DbEntity.Capture
        {
            ContributorId = contributorId,
            ClientCaptureId = model.ClientCaptureId,
            StoreId = store.Id,
            Store = store,
            ObservedAt = DateTime.SpecifyKind(model.ObservedAt.ToDateTimeUnspecified(), DateTimeKind.Utc),
            UtcOffsetMinutes = model.UtcOffsetMinutes,
            Status = CaptureStatusConstants.Pending,
            AutoVerify = model.AutoVerify,
        };
        capture.SetEnteredFields(model);
        capture.DetectedBarcodes = DetectedBarcodes.Parse(model.DetectedBarcodes);

        if (photo.Length > 0)
        {
            var cleaned = Clean(photo);
            capture.UploadedBytes = photo.Length;
            capture.StoredBytes = cleaned.Length;
            capture.UploadMode = UploadModes.Known(model.UploadMode);
            capture.PhotoPath = await _photos.Save(capture.Id, CurrentDate, cleaned);
        }

        await _context.AssignScanSession(capture);
        _context.Capture.Add(capture);
        try
        {
            await _context.SaveChangesAsync();
        }
        catch (Exception exception)
        {
            if (capture.PhotoPath is not null)
            {
                _photos.Delete(capture.PhotoPath);
            }

            if (exception is not DbUpdateException)
            {
                throw;
            }

            // The same capture sent twice at once: the first to be saved wins.
            _context.ChangeTracker.Clear();
            var winner = await FindByClientId(contributorId, model.ClientCaptureId);
            if (winner is null)
            {
                throw;
            }

            return winner;
        }

        if (capture.UploadedBytes is { } received)
        {
            _logger.LogInformation("Photo received: {UploadedBytes} bytes, {StoredBytes} stored, mode {UploadMode}, capture {CaptureId}", received, capture.StoredBytes, capture.UploadMode, capture.Id);
        }

        return capture.ToModel(await Trust());
    }

    public async Task<CaptureModel> Update(Guid captureId, CaptureUpdateModel model)
    {
        model.Validate();
        ProductBarcodeCheck.Require(model.ProductBarcode, nameof(model.ProductBarcode), refuseShopNumbers: true);
        var contributorId = await GetCallerContributorId();

        var capture = await Own(contributorId).WithCaptureIncludes().FirstOrDefaultAsync(x => x.Id == captureId)
            ?? throw new EntityNotFoundException(nameof(_context.Capture));

        if (capture.Status is not (CaptureStatusConstants.NeedsReview or CaptureStatusConstants.AwaitingVerification))
        {
            throw new EntityInUseException("Only a capture that is waiting for you can be verified.");
        }

        if (capture.PhotoPath is null && string.IsNullOrEmpty(model.ScannedBarcode) && string.IsNullOrEmpty(model.ProductBarcode))
        {
            throw new RequestValidationException(nameof(model.ScannedBarcode), "A capture without a photo needs a scanned barcode.");
        }

        // ProcessedAt stays set: it is how the processor knows this is a correction.
        capture.SetEnteredFields(model);
        capture.Status = CaptureStatusConstants.Pending;
        capture.ReviewReasons = [];
        capture.Attempts = 0;
        await _context.SaveChangesAsync();
        return capture.ToModel(await Trust());
    }

    /// <summary>
    /// Discards a capture that recorded nothing and is waiting on its owner, or was rejected. A pending one is refused: the processor may be working on it.
    /// </summary>
    public async Task Delete(Guid captureId)
    {
        var contributorId = await GetCallerContributorId();

        var capture = await Own(contributorId).FirstOrDefaultAsync(x => x.Id == captureId)
            ?? throw new EntityNotFoundException(nameof(_context.Capture));

        if (capture.Status is not (CaptureStatusConstants.NeedsReview or CaptureStatusConstants.AwaitingVerification or CaptureStatusConstants.Rejected))
        {
            throw new EntityInUseException("Only a price that has not been recorded, and is not being processed, can be discarded.");
        }

        _context.Capture.Remove(capture);
        await RemoveFromSession(capture);
        await _context.SaveChangesAsync();

        if (capture.PhotoPath is not null)
        {
            _photos.Delete(capture.PhotoPath);
        }
    }

    /// <summary>A session is as long as its captures: an emptied one goes, and the others shrink to what is left.</summary>
    private async Task RemoveFromSession(DbEntity.Capture capture)
    {
        if (capture.ScanSessionId is not { } sessionId)
        {
            return;
        }

        var session = await _context.ScanSession.FirstAsync(x => x.Id == sessionId);
        var others = await _context.Capture.Where(x => x.ScanSessionId == sessionId && x.Id != capture.Id)
            .Select(x => x.ObservedAt)
            .ToListAsync();
        if (others.Count == 0)
        {
            _context.ScanSession.Remove(session);
            return;
        }

        session.StartedAt = others.Min();
        session.EndedAt = others.Max();
    }

    private Task<TagTrust> Trust() => TagTrust.Load(_context, _tags);

    private IQueryable<DbEntity.Capture> Own(Guid contributorId) => _context.Capture.Where(x => x.ContributorId == contributorId);

    private async Task<CaptureModel?> FindByClientId(Guid contributorId, Guid clientCaptureId)
    {
        var capture = await Own(contributorId)
            .AsNoTracking()
            .WithCaptureIncludes()
            .FirstOrDefaultAsync(x => x.ClientCaptureId == clientCaptureId);
        return capture?.ToModel(await Trust());
    }

    /// <summary>Checks the photo and returns it without its metadata.</summary>
    private static byte[] Clean(byte[] photo)
    {
        if (photo.Length > PhotoMaxBytes)
        {
            throw new RequestValidationException("Photo", "The photo is larger than 25 MB.");
        }

        return JpegSanitizer.TryStripMetadata(photo, out var cleaned)
            ? cleaned
            : throw new RequestValidationException("Photo", "The photo is not a complete JPEG image.");
    }
}
