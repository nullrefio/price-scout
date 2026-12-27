using System.Globalization;
using System.Text.Json;
using System.Text.Json.Nodes;
using System.Text.Json.Serialization;
using System.Text.RegularExpressions;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Utilities;

/// <summary>
/// Reads one label from a model that was asked for a shape but not held to it. A value in the wrong form is converted where its meaning is certain, and otherwise left out; it never costs the rest of the label.
/// </summary>
public static partial class LenientLabel
{
    private static readonly JsonSerializerOptions s_json = new(JsonSerializerDefaults.Web) { Converters = { new JsonStringEnumConverter() } };

    private static readonly string[] s_numbers = ["quantity", "price", "unitPriceLabel", "regularPrice", "regularUnitPrice", "depositAmount", "savings", "dealQuantity", "dealTotal"];

    private static readonly Dictionary<string, string> s_units = new(StringComparer.OrdinalIgnoreCase)
    {
        ["g"] = "Gram", ["gr"] = "Gram", ["grams"] = "Gram",
        ["kg"] = "Kilogram", ["kilograms"] = "Kilogram",
        ["ml"] = "Millilitre", ["milliliter"] = "Millilitre",
        ["l"] = "Litre", ["ltr"] = "Litre", ["liter"] = "Litre",
        ["pc"] = "Piece", ["pcs"] = "Piece", ["pieces"] = "Piece", ["tk"] = "Piece",
    };

    /// <param name="dropped">Gets the names of the values that had to be left out.</param>
    public static DbEntity.CaptureExtraction? Read(JsonElement element, ICollection<string>? dropped = null)
    {
        if (element.ValueKind != JsonValueKind.Object)
        {
            return null;
        }

        var label = JsonObject.Create(element)!;
        foreach (var key in s_numbers)
        {
            if (label[key] is JsonValue value && value.TryGetValue<string>(out var text))
            {
                label[key] = Number(text) is { } number ? JsonValue.Create(number) : null;
                if (label[key] is null && !string.IsNullOrWhiteSpace(text))
                {
                    dropped?.Add(key);
                }
            }
        }

        foreach (var key in (string[])["unit", "unitPriceBasis"])
        {
            if (label[key] is JsonValue value && value.TryGetValue<string>(out var text) && s_units.TryGetValue(text.Trim().TrimEnd('.'), out var unit))
            {
                label[key] = unit;
            }
        }

        while (true)
        {
            try
            {
                return label.Deserialize<DbEntity.CaptureExtraction>(s_json);
            }
            catch (JsonException exception)
            {
                if (!Remove(label, exception.Path, dropped))
                {
                    return null;
                }
            }
        }
    }

    /// <summary>A price given as text, such as <c>14.58 EUR/KG</c> or <c>3,50 €</c>. A deal such as <c>2/10.00</c> or an amount in cents is not one.</summary>
    private static decimal? Number(string text)
        => Amount().Match(text) is { Success: true } match && decimal.TryParse(match.Groups[1].Value.Replace(',', '.'), NumberStyles.Number, CultureInfo.InvariantCulture, out var number)
            ? number
            : null;

    private static bool Remove(JsonObject label, string? path, ICollection<string>? dropped)
    {
        var keys = (path ?? string.Empty).Split('.').Skip(1).ToArray();
        var holder = label;
        for (var i = 0; i < keys.Length; i++)
        {
            var key = keys[i].Split('[')[0];
            if (i < keys.Length - 1 && key == keys[i] && holder[key] is JsonObject inner)
            {
                holder = inner;
                continue;
            }

            var found = holder.Select(x => x.Key).FirstOrDefault(x => string.Equals(x, key, StringComparison.OrdinalIgnoreCase));
            if (found is null)
            {
                return false;
            }

            dropped?.Add(found);
            return holder.Remove(found);
        }

        return false;
    }

    [GeneratedRegex(@"^\s*(?:€|\$|£|EUR|USD|GBP)?\s*(\d+(?:[.,]\d+)?)\s*(?:€|\$|£|EUR|USD|GBP)?\s*(?:/\s*\p{L}+\.?)?\s*$", RegexOptions.IgnoreCase)]
    private static partial Regex Amount();
}
