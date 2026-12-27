namespace Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

public enum LabelExtractionStatus
{
    Succeeded,
    NotConfigured,
    Failed,
}

/// <param name="IsTransient">A failure that may go away if the same photo is sent again.</param>
/// <param name="Detail">For <see cref="LabelExtractionStatus.NotConfigured"/>, which setting is missing. Names settings only, never a value of a key.</param>
public record LabelExtractionResult(LabelExtractionStatus Status, DbEntity.CaptureExtraction? Extraction = null, bool IsTransient = false, string? Detail = null);

/// <summary>Reads a shelf-label photo. Implementations never throw, except for cancellation of <paramref name="cancellationToken"/>.</summary>
public interface ILabelExtractor
{
    Task<LabelExtractionResult> Extract(byte[] jpeg, CancellationToken cancellationToken = default);

    /// <summary>Where the price tags are in a photo of a shelf, without reading them. Empty when they cannot be found, or finding them is not supported.</summary>
    Task<IReadOnlyList<TagBox>> LocateTags(byte[] jpeg, int maxTags, CancellationToken cancellationToken = default)
        => Task.FromResult<IReadOnlyList<TagBox>>([]);

    /// <summary>Reads every price tag in a photo of a shelf, in one call.</summary>
    Task<ShelfExtractionResult> ExtractShelf(byte[] jpeg, int maxTags, CancellationToken cancellationToken = default)
        => Task.FromResult(new ShelfExtractionResult(LabelExtractionStatus.NotConfigured));
}
