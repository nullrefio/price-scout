using System.Text.Json;
using System.Text.Json.Serialization;

namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>How sure the model said it was of each field it read: <c>high</c>, <c>medium</c> or <c>low</c>. Null when it did not say.</summary>
[ModelIgnore]
[JsonConverter(typeof(ExtractionConfidenceConverter))]
public class ExtractionConfidence
{
    public string? NameRaw { get; set; }
    public string? NameEn { get; set; }
    public string? Brand { get; set; }
    public string? Quantity { get; set; }
    public string? Unit { get; set; }
    public string? Price { get; set; }
    public string? CurrencyCode { get; set; }
    public string? DepositAmount { get; set; }
}

/// <summary>The answer comes from a model, so anything but the three words is dropped rather than failing the whole reading.</summary>
public class ExtractionConfidenceConverter : JsonConverter<ExtractionConfidence>
{
    public override ExtractionConfidence? Read(ref Utf8JsonReader reader, Type typeToConvert, JsonSerializerOptions options)
    {
        using var document = JsonDocument.ParseValue(ref reader);
        var root = document.RootElement;
        if (root.ValueKind != JsonValueKind.Object)
        {
            return null;
        }

        string? Level(string name)
            => root.EnumerateObject().FirstOrDefault(x => x.Name.Equals(name, StringComparison.OrdinalIgnoreCase)).Value is { ValueKind: JsonValueKind.String } value
                && value.GetString()!.Trim().ToLowerInvariant() is "high" or "medium" or "low"
                    ? value.GetString()!.Trim().ToLowerInvariant()
                    : null;

        return new ExtractionConfidence
        {
            NameRaw = Level("nameRaw"),
            NameEn = Level("nameEn"),
            Brand = Level("brand"),
            Quantity = Level("quantity"),
            Unit = Level("unit"),
            Price = Level("price"),
            CurrencyCode = Level("currencyCode"),
            DepositAmount = Level("depositAmount"),
        };
    }

    public override void Write(Utf8JsonWriter writer, ExtractionConfidence value, JsonSerializerOptions options)
    {
        writer.WriteStartObject();
        writer.WriteString("nameRaw", value.NameRaw);
        writer.WriteString("nameEn", value.NameEn);
        writer.WriteString("brand", value.Brand);
        writer.WriteString("quantity", value.Quantity);
        writer.WriteString("unit", value.Unit);
        writer.WriteString("price", value.Price);
        writer.WriteString("currencyCode", value.CurrencyCode);
        writer.WriteString("depositAmount", value.DepositAmount);
        writer.WriteEndObject();
    }
}
