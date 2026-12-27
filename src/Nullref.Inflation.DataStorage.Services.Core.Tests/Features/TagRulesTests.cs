using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

/// <summary>Fixtures that mirror what sample Walmart, Target and Publix tags show. They say what the rules do with a transcription, not that a model transcribes a tag this way.</summary>
public class TagRulesTests
{
    private static DbEntity.CaptureExtraction Fit(Action<DbEntity.CaptureExtraction> fill)
    {
        var read = new DbEntity.CaptureExtraction { CurrencyCode = "USD" };
        fill(read);
        return read.Fit();
    }

    [Theory]
    [InlineData("01871362830", "018713628305")] // towel: the leading zero kept
    [InlineData("1871362830", "018713628305")]  // the same with the zero dropped, as printed
    [InlineData("68113115039", "681131150392")] // bath mat
    public void Candidate_WalmartDigits_GetTheirCheckDigit(string printed, string expected)
        => Assert.Equal(expected, TagRules.Candidate("Walmart", printed));

    [Theory]
    [InlineData("Walmart", "21234567899")] // number system 2: the shop's own
    [InlineData("Walmart", "41234567890")] // number system 4
    [InlineData("Walmart", "123456789")]   // too short
    [InlineData("Walmart", "68113115O39")] // not digits
    [InlineData("Target", "68113115039")]  // not a chain known to print it
    [InlineData(null, "68113115039")]
    public void Candidate_AnythingElse_IsNone(string? chain, string printed)
        => Assert.Null(TagRules.Candidate(chain, printed));

    [Fact]
    public void Walmart_Towel()
    {
        var read = Fit(x =>
        {
            x.NameRaw = "EV YOGA HAND TOWEL";
            x.Price = 6.96m;
            x.RawSize = "1.0EA";
            x.UnitPriceText = "$6.96 EACH/EA";
            x.UnitPriceLabel = 6.96m;
            x.UnitPriceBasis = UnitConstants.Piece;
            x.Chain = "Walmart";
            x.CandidateUpcDigits = "1871362830";
            x.ShelfCodes = ["575532287", "0258-0001-0009", "03-6283", " "];
            x.TagDate = "04/22/20";
        });

        Assert.Equal((1m, UnitConstants.Piece), (read.Quantity!.Value, read.Unit!.Value));
        Assert.Equal("018713628305", read.CandidateGtin);
        Assert.Equal(["575532287", "0258-0001-0009", "03-6283"], read.ShelfCodes!);
        // A label's own date says nothing about how long the price holds.
        Assert.Equal(("04/22/20", null, null), (read.TagDate, read.ValidUntil, read.PriceType));
    }

    [Fact]
    public void Walmart_BathMat_OneSize()
    {
        var read = Fit(x =>
        {
            x.Price = 11.86m;
            x.RawSize = "ONESZ";
            x.Chain = "Walmart";
            x.CandidateUpcDigits = "68113115039";
        });

        Assert.Equal((1m, UnitConstants.Piece), (read.Quantity!.Value, read.Unit!.Value));
        Assert.Equal("681131150392", read.CandidateGtin);
    }

    [Fact]
    public void Target_AsAdvertised_IsAPromotionWithNoInventedYear()
    {
        var read = Fit(x =>
        {
            x.NameRaw = "Xbox 360 Final Fantasy XIII Special Edition Bundle";
            x.Price = 399.99m;
            x.PriceBadge = "as advertised";
            x.ValidFrom = "3/9";
            x.ValidUntil = "3/13";
            x.Chain = "Target";
            x.CandidateUpcDigits = "810043723";
            x.ShelfCodes = ["207-21-0008", "810043723", "1- 1-1.01"];
        });

        Assert.Equal(PriceTypeConstants.Promotion, read.PriceType);
        Assert.Equal(("3/13", null, null), (read.ValidUntil, read.ValidUntilDate, read.CandidateGtin));
    }

    [Theory]
    [InlineData("3/13/2026", "2026-03-13")]
    [InlineData("12/31/26", "2026-12-31")]
    [InlineData("3/13", null)]
    [InlineData("2/30/2026", null)]
    public void Date_IsParsedOnlyWithItsYear(string printed, string? expected)
        => Assert.Equal(expected, Fit(x => x.ValidUntil = printed).ValidUntilDate);

    [Theory]
    [InlineData("SAVE 1.66", PriceTypeConstants.Promotion)]
    [InlineData("CLEARANCE", PriceTypeConstants.Promotion)]
    [InlineData("Rollback", PriceTypeConstants.Promotion)]
    [InlineData("LOW PRICE", null)]
    [InlineData("LOVE TO SAVE HERE", PriceTypeConstants.Promotion)]
    public void PriceType_FollowsTheWording(string badge, PriceTypeConstants? expected)
        => Assert.Equal(expected, Fit(x =>
        {
            x.Price = 3.99m;
            x.PriceBadge = badge;
        }).PriceType);

    [Theory]
    [InlineData("6-128 OZ", "fluid", 3785.41, UnitConstants.Millilitre)]
    [InlineData("8-13 OZ", "weight", 368.54, UnitConstants.Gram)]
    [InlineData("12 FL OZ", null, 354.88, UnitConstants.Millilitre)]
    [InlineData("1 LB 4 OZ", null, 566.99, UnitConstants.Gram)]
    [InlineData("1 GAL", null, 3785.41, UnitConstants.Millilitre)]
    [InlineData("2 QT", null, 1892.71, UnitConstants.Millilitre)]
    public void Size_UsUnits_BecomeMetric(string raw, string? kind, double amount, UnitConstants unit)
    {
        var read = Fit(x =>
        {
            x.RawSize = raw;
            x.OzKind = kind;
        });

        Assert.Equal(((decimal)amount, unit), (read.Quantity!.Value, read.Unit!.Value));
        Assert.Equal(raw, read.RawSize);
    }

    [Fact]
    public void Size_BareOunceWithNoKind_IsDoubted()
        => Assert.Equal("low", Fit(x => x.RawSize = "13 OZ").Confidence!.Unit);

    /// <summary>Whether the price over the size read agrees with the tag's unit price, as the pipeline will see it.</summary>
    private static bool Agrees(DbEntity.CaptureExtraction read)
    {
        var shown = new DbEntity.CaptureExtraction { Price = read.Price, Quantity = read.Quantity, Unit = read.Unit, UnitPriceLabel = read.UnitPriceLabel };
        return FieldChecks.From(read, shown, null)["price"] == FieldChecks.Confident;
    }

    [Theory]
    [InlineData("6.75", "6-128 OZ", "fluid", "5.27¢ PER OZ")]       // milk
    [InlineData("6.49", "8-13 OZ", "weight", "49.92¢ PER OZ")]      // pizza
    [InlineData("2/10.00", "12-9 OZ", "weight", "55.56¢ PER OZ")]   // cheese, two for ten
    public void UnitPrice_PublixTags_Agree(string price, string size, string kind, string unitPrice)
        => Assert.True(Agrees(Publix(price, size, kind, unitPrice)));

    [Theory]
    [InlineData("6.75", "768 OZ", "fluid", "5.27¢ PER OZ")]    // the case count multiplied in
    [InlineData("6.49", "8 OZ", "weight", "49.92¢ PER OZ")]    // the case count as the size
    [InlineData("10.00", "12-9 OZ", "weight", "55.56¢ PER OZ")] // the deal total as the price of one
    public void UnitPrice_WrongReading_DoesNotAgree(string price, string size, string kind, string unitPrice)
        => Assert.False(Agrees(Publix(price, size, kind, unitPrice)));

    private static DbEntity.CaptureExtraction Publix(string price, string size, string kind, string unitPrice) => Fit(x =>
    {
        if (price.Contains('/'))
        {
            x.PriceText = price;
        }
        else
        {
            x.Price = decimal.Parse(price, System.Globalization.CultureInfo.InvariantCulture);
        }

        x.RawSize = size;
        x.OzKind = kind;
        x.UnitPriceText = unitPrice;
    });

    [Theory]
    [InlineData("2/10.00", 2, 10.00, 5.00)]
    [InlineData("3 for $5", 3, 5, 1.67)]
    [InlineData("BUY 2 FOR 7.00", 2, 7.00, 3.50)]
    public void Deal_GivesThePriceOfOneAndIsAPromotion(string printed, int count, double total, double each)
    {
        var read = Fit(x => x.PriceText = printed);

        Assert.Equal((count, (decimal)total, (decimal)each), (read.DealQuantity!.Value, read.DealTotal!.Value, read.Price!.Value));
        Assert.Equal(PriceTypeConstants.Promotion, read.PriceType);
    }

    [Fact]
    public void Deal_APlainPrice_IsNone()
    {
        var read = Fit(x =>
        {
            x.PriceText = "$6.49";
            x.Price = 6.49m;
        });

        Assert.Equal((null, null, 6.49m), (read.DealQuantity, read.PriceType, read.Price!.Value));
    }

    /// <summary>Anthropic's structured output takes at most 16 parameters with a union type.</summary>
    [Fact]
    public void Schema_StaysWithinTheUnionLimit()
        => Assert.True(System.Text.Json.JsonSerializer.Serialize(LabelPrompt.Schema()).Split("\"anyOf\"").Length - 1 <= 16);

    [Fact]
    public void Fit_EmptyTexts_AreNothing()
    {
        var read = Fit(x =>
        {
            x.NameRaw = "";
            x.RawSize = "";
            x.CandidateUpcDigits = "";
            x.OzKind = "";
            x.ValidUntil = "";
        });

        Assert.Equal((null, null, null, null, null), (read.NameRaw, read.RawSize, read.CandidateGtin, read.ValidUntil, read.PriceType));
    }
}
