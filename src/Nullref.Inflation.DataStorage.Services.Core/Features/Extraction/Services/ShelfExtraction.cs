using System.Text.Json;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

/// <summary>Where a tag is in the photo, as fractions of its width and height.</summary>
public record TagBox(double X, double Y, double Width, double Height);

public record ShelfTag(DbEntity.CaptureExtraction Label, TagBox? Box, string? Legibility);

/// <summary>Why a shelf was not read, as far as the extractor can tell.</summary>
public enum ShelfFailure
{
    /// <summary>The model answered with something that is not the shape asked for.</summary>
    Unusable,
    TimedOut,
    Unavailable,

    /// <summary>The answer was cut off: more tags than it has room for.</summary>
    TooMany,
}

/// <param name="Detail">As <see cref="LabelExtractionResult.Detail"/>.</param>
public record ShelfExtractionResult(LabelExtractionStatus Status, IReadOnlyList<ShelfTag>? Tags = null, string? Detail = null, ShelfFailure? Failure = null)
{
    public static ShelfExtractionResult Failed(ShelfFailure failure) => new(LabelExtractionStatus.Failed, Failure: failure);

    /// <summary>A call that threw: cut short by its time limit, or not answered.</summary>
    public static ShelfFailure FailureOf(Exception exception)
        => exception is OperationCanceledException or TimeoutException || exception.InnerException is OperationCanceledException or TimeoutException
            ? ShelfFailure.TimedOut
            : exception is JsonException or InvalidOperationException or KeyNotFoundException ? ShelfFailure.Unusable : ShelfFailure.Unavailable;
}

public static class ShelfAnswer
{
    private static readonly JsonSerializerOptions s_json = new(JsonSerializerDefaults.Web);

    /// <summary>The tags of an answer. One that cannot be read is left out rather than failing the rest.</summary>
    public static ShelfExtractionResult Parse(string text, ICollection<string>? dropped = null)
    {
        using var document = JsonDocument.Parse(text);
        if (document.RootElement.ValueKind != JsonValueKind.Object || !document.RootElement.TryGetProperty("tags", out var list) || list.ValueKind != JsonValueKind.Array)
        {
            return ShelfExtractionResult.Failed(ShelfFailure.Unusable);
        }

        var tags = new List<ShelfTag>();
        foreach (var element in list.EnumerateArray())
        {
            var label = LenientLabel.Read(element, dropped);
            if (label is null)
            {
                continue;
            }

            label.Gtin = null;
            var legibility = element.TryGetProperty("legibility", out var said) && said.ValueKind == JsonValueKind.String ? said.GetString() : null;
            tags.Add(new ShelfTag(label, Box(element), legibility));
        }

        // Entries were there and not one could be read: that is not an empty shelf.
        return tags.Count == 0 && list.GetArrayLength() > 0
            ? ShelfExtractionResult.Failed(ShelfFailure.Unusable)
            : new ShelfExtractionResult(LabelExtractionStatus.Succeeded, tags);
    }

    /// <summary>The boxes of an answer to <see cref="LabelPrompt.LocateSystem"/>, those that cover something.</summary>
    public static IReadOnlyList<TagBox> Boxes(string text, int maxTags)
    {
        using var document = JsonDocument.Parse(text);
        if (document.RootElement.ValueKind != JsonValueKind.Object || !document.RootElement.TryGetProperty("tags", out var list) || list.ValueKind != JsonValueKind.Array)
        {
            return [];
        }

        var boxes = new List<TagBox>();
        foreach (var element in list.EnumerateArray())
        {
            try
            {
                if (element.ValueKind == JsonValueKind.Object && element.Deserialize<TagBox>(s_json) is { Width: > 0 and <= 1, Height: > 0 and <= 1, X: >= 0 and < 1, Y: >= 0 and < 1 } box)
                {
                    boxes.Add(box);
                }
            }
            catch (JsonException)
            {
                // One malformed box.
            }
        }

        return [.. boxes.Take(maxTags)];
    }

    /// <summary>Where the tag is. A box that cannot be read only costs the tag its crop.</summary>
    private static TagBox? Box(JsonElement tag)
    {
        try
        {
            return tag.TryGetProperty("box", out var at) && at.ValueKind == JsonValueKind.Object ? at.Deserialize<TagBox>(s_json) : null;
        }
        catch (JsonException)
        {
            return null;
        }
    }
}
