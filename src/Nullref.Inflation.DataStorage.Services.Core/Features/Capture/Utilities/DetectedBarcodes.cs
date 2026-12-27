using System.Text.Json;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

public static class DetectedBarcodes
{
    public const int Max = 20;

    private static readonly JsonSerializerOptions s_json = new(JsonSerializerDefaults.Web);

    /// <summary>The list is a hint: one that cannot be read is dropped rather than losing the capture.</summary>
    public static List<DbEntity.DetectedBarcode>? Parse(string? json)
    {
        if (string.IsNullOrWhiteSpace(json))
        {
            return null;
        }

        try
        {
            var codes = JsonSerializer.Deserialize<List<DbEntity.DetectedBarcode?>>(json, s_json)?
                .OfType<DbEntity.DetectedBarcode>()
                // PostgreSQL json cannot hold a NUL.
                .Where(x => x.Value is { Length: > 0 and <= DbEntity.Capture.MaxLengthValues.ScannedBarcode } && !x.Value.Contains('\0') && x.Format?.Contains('\0') != true)
                .Take(Max)
                .ToList();
            return codes is { Count: > 0 } ? codes : null;
        }
        catch (JsonException)
        {
            return null;
        }
    }
}
