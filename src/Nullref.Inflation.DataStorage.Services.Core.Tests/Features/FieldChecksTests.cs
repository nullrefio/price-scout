using System.Text.Json;
using Nullref.Inflation.DataStorage.Entity;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class FieldChecksTests
{
    private static CaptureExtraction Read(ExtractionConfidence? confidence = null) => new()
    {
        NameRaw = "Kanamunad",
        NameEn = "Chicken eggs",
        NameLanguage = "et",
        Quantity = 6,
        Unit = UnitConstants.Piece,
        Price = 2.60m,
        CurrencyCode = "EUR",
        Confidence = confidence,
    };

    [Fact]
    public void The_model_level_becomes_confident_or_check()
    {
        var read = Read(new ExtractionConfidence { NameRaw = "high", Price = "medium", CurrencyCode = "low" });

        var checks = FieldChecks.From(read, Read(), null);

        Assert.Equal(FieldChecks.Confident, checks["name"]);
        Assert.Equal(FieldChecks.Check, checks["price"]);
        Assert.Equal(FieldChecks.Check, checks["currency"]);
        Assert.False(checks.ContainsKey("size"));
    }

    [Fact]
    public void With_no_signal_nothing_is_claimed()
    {
        var read = Read();
        read.NameLanguage = "en";

        Assert.Empty(FieldChecks.From(read, Read(), null));
        Assert.Empty(FieldChecks.From(null, Read(), 2.60m));
    }

    [Fact]
    public void A_translation_and_a_typed_value_are_not_marked()
    {
        var shown = Read();
        shown.NameRaw = "Typed by hand";

        var checks = FieldChecks.From(Read(new ExtractionConfidence { NameRaw = "high", NameEn = "low" }), shown, null);

        Assert.False(checks.ContainsKey("nameEn"));
        Assert.False(checks.ContainsKey("name"));
    }

    [Theory]
    [InlineData(0.43, FieldChecks.Confident)]
    [InlineData(0.99, FieldChecks.Check)]
    public void The_unit_price_on_the_label_checks_price_and_size(double printed, string expected)
    {
        var shown = Read();
        shown.UnitPriceLabel = (decimal)printed;

        var checks = FieldChecks.From(Read(), shown, null);

        Assert.Equal(expected, checks["price"]);
        Assert.Equal(expected, checks["size"]);
    }

    [Fact]
    public void A_typed_price_that_differs_is_checked()
    {
        var shown = Read();
        shown.Price = 2.90m;

        var checks = FieldChecks.From(Read(new ExtractionConfidence { Price = "high" }), shown, 2.90m);

        Assert.Equal(FieldChecks.Check, checks["price"]);
    }

    [Fact]
    public void A_confidence_the_model_garbles_is_dropped_not_fatal()
    {
        var options = new JsonSerializerOptions(JsonSerializerDefaults.Web);

        var read = JsonSerializer.Deserialize<CaptureExtraction>("""{"price":1.5,"confidence":{"price":"HIGH","brand":7,"unit":"sure"}}""", options)!;
        var odd = JsonSerializer.Deserialize<CaptureExtraction>("""{"price":1.5,"confidence":"high"}""", options)!;

        Assert.Equal("high", read.Confidence!.Price);
        Assert.Null(read.Confidence.Brand);
        Assert.Null(read.Confidence.Unit);
        Assert.Null(odd.Confidence);
    }
}
