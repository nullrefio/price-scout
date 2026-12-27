using System.Text.Json;
using Nullref.Inflation.AdminServices.Features.Failures.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Photo.Services;

namespace Nullref.Inflation.AdminServices.Features.Failures.Services;

public interface IFailureService
{
    /// <summary>Captures that went to review, newest first, the latest <see cref="FailureService.MaxFailures"/>.</summary>
    [QueryMethod]
    Task<ListItemsModel<FailureModel>> GetFailures();

    [QueryMethod]
    Task<FailureDetailModel> GetFailure(Guid captureId);

    /// <summary>The kept photo, as the server holds it. Not found when the capture has none left.</summary>
    [QueryMethod]
    Task<FailurePhotoModel> GetPhoto(Guid captureId);

    /// <summary>
    /// Puts a capture in review back in the queue to be read again from its photo. The phone API's worker does the reading, so this host needs no label reader or key.
    /// </summary>
    [CommandMethod]
    Task UpdateRetry(Guid captureId);
}

/// <summary>
/// The failed captures and what is kept of them. It writes only the columns of a capture that a retry resets (the admin database login is granted exactly those) and reads photos from a read-only copy of the phone API's photo folder.
/// </summary>
[ScopedLifetime]
public class FailureService : ServiceBase, IFailureService
{
    public const int MaxFailures = 200;

    private static readonly JsonSerializerOptions Pretty = new() { WriteIndented = true, DefaultIgnoreCondition = System.Text.Json.Serialization.JsonIgnoreCondition.WhenWritingNull };

    private readonly IPhotoStorage _photos;

    public FailureService(IServiceConfiguration serviceConfiguration, IPhotoStorage photos)
        : base(serviceConfiguration)
    {
        _photos = photos.ThrowIfArgumentNull();
    }

    public async Task<ListItemsModel<FailureModel>> GetFailures()
    {
        var rows = await _context.Capture.AsNoTracking()
            .Where(Failed)
            .OrderByDescending(x => x.CreatedTimestamp).ThenBy(x => x.Id)
            .Take(MaxFailures)
            .Select(x => new Row
            {
                Id = x.Id,
                ContributorId = x.ContributorId,
                CreatedTimestamp = x.CreatedTimestamp,
                ProcessedAt = x.ProcessedAt,
                Status = x.Status,
                ErrorReasons = x.ErrorReasons,
                ReviewReasons = x.ReviewReasons,
                StoreName = x.Store.Name,
                City = x.Store.City,
                CountryCode = x.Store.CountryCode,
                UploadMode = x.UploadMode,
                Attempts = x.Attempts,
                PhotoPath = x.PhotoPath,
                StoredBytes = x.StoredBytes,
                Extraction = x.Extraction,
                NameRaw = x.NameRaw,
                Price = x.Price,
                CurrencyCode = x.CurrencyCode,
                ProductGtin = x.ProductGtin,
                ScannedBarcode = x.ScannedBarcode,
            })
            .ToListAsync();

        return new ListItemsModel<FailureModel> { Items = rows.Select(ToModel).ToList() };
    }

    public async Task<FailureDetailModel> GetFailure(Guid captureId)
    {
        var capture = await _context.Capture.AsNoTracking()
            .Where(x => x.Id == captureId)
            .Select(x => new
            {
                Row = new Row
                {
                    Id = x.Id,
                    ContributorId = x.ContributorId,
                    CreatedTimestamp = x.CreatedTimestamp,
                    ProcessedAt = x.ProcessedAt,
                    Status = x.Status,
                    ErrorReasons = x.ErrorReasons,
                    ReviewReasons = x.ReviewReasons,
                    StoreName = x.Store.Name,
                    City = x.Store.City,
                    CountryCode = x.Store.CountryCode,
                    UploadMode = x.UploadMode,
                    Attempts = x.Attempts,
                    PhotoPath = x.PhotoPath,
                    StoredBytes = x.StoredBytes,
                    Extraction = x.Extraction,
                    NameRaw = x.NameRaw,
                    Price = x.Price,
                    CurrencyCode = x.CurrencyCode,
                    ProductGtin = x.ProductGtin,
                    ScannedBarcode = x.ScannedBarcode,
                },
                x.ClientCaptureId,
                x.DetectedBarcodes,
            })
            .FirstOrDefaultAsync()
            ?? throw new EntityNotFoundException(nameof(_context.Capture));

        var calls = await _context.AiCall.AsNoTracking()
            .Where(x => x.CaptureId == captureId || (x.CaptureId == null && x.ClientRequestId == capture.ClientCaptureId))
            .OrderBy(x => x.StartedAt)
            .ToListAsync();

        return new FailureDetailModel
        {
            Failure = ToModel(capture.Row),
            ExtractionJson = capture.Row.Extraction is null ? null : JsonSerializer.Serialize(capture.Row.Extraction, Pretty),
            CurrentReasons = [.. capture.Row.ReviewReasons],
            DetectedBarcodes = capture.DetectedBarcodes?.Select(x => x.Format is null ? x.Value : $"{x.Value} ({x.Format})").ToList() ?? [],
            Calls = calls.Select(x => new FailureCallModel
            {
                StartedAt = x.StartedAt.ToLocalDateTime(),
                Model = x.Model,
                Outcome = x.Outcome,
                ErrorType = x.ErrorType,
                HttpStatus = x.HttpStatus,
                FinishReason = x.FinishReason,
                DurationMs = x.DurationMs,
                InputTokens = x.InputTokens,
                OutputTokens = x.OutputTokens,
                ImageWidth = x.ImageWidth,
                ImageHeight = x.ImageHeight,
            }).ToList(),
        };
    }

    public async Task<FailurePhotoModel> GetPhoto(Guid captureId)
    {
        var path = await _context.Capture.AsNoTracking().Where(x => x.Id == captureId).Select(x => x.PhotoPath).FirstOrDefaultAsync();
        var content = path is null ? null : await _photos.Read(path);
        return content is null ? throw new EntityNotFoundException("photo") : new FailurePhotoModel { Content = content };
    }

    public async Task UpdateRetry(Guid captureId)
    {
        var capture = await _context.Capture.FirstOrDefaultAsync(x => x.Id == captureId)
            ?? throw new EntityNotFoundException(nameof(_context.Capture));

        if (capture.Status != CaptureStatusConstants.NeedsReview)
        {
            throw new EntityInUseException("Only a capture that is waiting in review can be read again.");
        }

        if (capture.PhotoPath is null || !_photos.Exists(capture.PhotoPath))
        {
            throw new EntityInUseException("The photo is no longer on the server, so there is nothing to read again.");
        }

        // The state a fresh upload has. ErrorReasons stay, so the list still says what went wrong the first time. Nothing else changes: the phone's own barcodes and what the person typed are kept.
        capture.Status = CaptureStatusConstants.Pending;
        capture.Attempts = 0;
        capture.ProcessedAt = null;
        capture.Extraction = null;
        capture.ReviewReasons = [];
        capture.MatchedProductId = null;
        capture.ProductGtin = null;
        capture.VerifiedAutomatically = false;
        await _context.SaveChangesAsync();
    }

    /// <summary>A capture that failed at some time, or is in review now (the older ones, from before the reasons were kept).</summary>
    private static readonly System.Linq.Expressions.Expression<Func<DbEntity.Capture, bool>> Failed
        = x => x.ErrorReasons.Count > 0 || x.Status == CaptureStatusConstants.NeedsReview;

    private FailureModel ToModel(Row x)
    {
        var read = x.Extraction;
        return new FailureModel
        {
            CaptureId = x.Id,
            ContributorId = x.ContributorId,
            ReceivedAt = x.CreatedTimestamp.ToLocalDateTime(),
            ProcessedAt = x.ProcessedAt?.ToLocalDateTime(),
            Status = x.Status,
            Reasons = [.. x.ErrorReasons.Count > 0 ? x.ErrorReasons : x.ReviewReasons],
            StoreName = x.StoreName,
            City = x.City,
            CountryCode = x.CountryCode,
            UploadMode = x.UploadMode,
            Attempts = x.Attempts,
            HasPhoto = x.PhotoPath is not null && _photos.Exists(x.PhotoPath),
            PhotoBytes = x.StoredBytes,
            ProductName = x.NameRaw ?? read?.NameRaw,
            Price = x.Price ?? read?.Price,
            CurrencyCode = x.CurrencyCode ?? read?.CurrencyCode,
            Barcode = x.ProductGtin ?? x.ScannedBarcode ?? read?.Gtin,
        };
    }

    private sealed class Row
    {
        public Guid Id { get; init; }
        public Guid ContributorId { get; init; }
        public DateTime CreatedTimestamp { get; init; }
        public DateTime? ProcessedAt { get; init; }
        public CaptureStatusConstants Status { get; init; }
        public List<string> ErrorReasons { get; init; } = [];
        public List<string> ReviewReasons { get; init; } = [];
        public string StoreName { get; init; } = string.Empty;
        public string City { get; init; } = string.Empty;
        public string CountryCode { get; init; } = string.Empty;
        public string? UploadMode { get; init; }
        public int Attempts { get; init; }
        public string? PhotoPath { get; init; }
        public int? StoredBytes { get; init; }
        public DbEntity.CaptureExtraction? Extraction { get; init; }
        public string? NameRaw { get; init; }
        public decimal? Price { get; init; }
        public string? CurrencyCode { get; init; }
        public string? ProductGtin { get; init; }
        public string? ScannedBarcode { get; init; }
    }
}
