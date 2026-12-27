using System.Security.Cryptography;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

/// <summary>Reads the price tags found in a photo one at a time, each from its own cut.</summary>
public static class TagReader
{
    /// <summary>Room around a found tag when it is read by itself. Boxes from a whole photo are rough.</summary>
    private const double Margin = 0.25;

    private const int AtOnce = 4;

    public static async Task<List<(TagBox Box, LabelExtractionResult Result)>> Read(ILabelExtractor extractor, ShelfImage image, IReadOnlyList<TagBox> boxes)
    {
        var cuts = boxes.Select(x => (Box: x, Jpeg: image.Crop(x, Margin))).Where(x => x.Jpeg is not null).ToList();
        using var gate = new SemaphoreSlim(AtOnce);
        var reads = await Task.WhenAll(cuts.Select(async cut =>
        {
            await gate.WaitAsync();
            try
            {
                var result = await extractor.Extract(cut.Jpeg!);
                // Once more: the others have been read, so one passing failure should not lose this tag.
                return (cut.Box, Result: result.Status == LabelExtractionStatus.Succeeded ? result : await extractor.Extract(cut.Jpeg!));
            }
            finally
            {
                gate.Release();
            }
        }));

        return [.. reads];
    }

    /// <summary>The id of the capture made from tag number <paramref name="index"/>: the same each time, so that a repeat makes nothing twice.</summary>
    public static Guid CaptureId(Guid requestId, int index)
    {
        Span<byte> input = stackalloc byte[20];
        requestId.TryWriteBytes(input);
        BitConverter.TryWriteBytes(input[16..], index);
        return new Guid(SHA256.HashData(input).AsSpan(0, 16));
    }
}
