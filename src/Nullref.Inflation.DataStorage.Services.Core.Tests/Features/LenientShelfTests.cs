using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class LenientShelfTests
{
    // The forms a model gave for real Estonian tags when it was not told the types.
    private const string TwoTags = """
        {"tags":[
          {"nameRaw":"SINEP MAHEDAMIATSELINE","quantity":240,"unit":"g","price":3.50,"currencyCode":"EUR","priceType":"Regular",
           "unitPriceLabel":"14.58 EUR/KG","unitPriceBasis":"kg","box":{"x":0.1,"y":0,"width":0.2,"height":0.5},"legibility":"clear"},
          {"nameRaw":"KANAMUNAD","quantity":"6","unit":"Piece","price":"2,60 €","currencyCode":"EUR","priceType":"Allahindlus",
           "unitPriceLabel":"0.43 EUR/TÜKK","unitPriceBasis":"Piece","box":{"x":"left"},"confidence":{"price":"high","unit":"certain"}}
        ]}
        """;

    [Fact]
    public void Truncated_json_is_reported_as_unusable_not_thrown_away_silently()
        => Assert.Equal(ShelfFailure.Unusable, ShelfExtractionResult.FailureOf(Assert.ThrowsAny<System.Text.Json.JsonException>(() => ShelfAnswer.Parse(TwoTags[..200]))));

    [Fact]
    public void Boxes_that_cover_nothing_are_left_out()
        => Assert.Single(ShelfAnswer.Boxes("""{"tags":[{"x":0.1,"y":0.2,"width":0.2,"height":0.1},{"x":2,"y":0,"width":0,"height":1},"none"]}""", 20));

    [Fact]
    public void Values_in_the_wrong_form_do_not_cost_the_tag()
    {
        var dropped = new List<string>();

        var result = ShelfAnswer.Parse(TwoTags, dropped);

        Assert.Equal(LabelExtractionStatus.Succeeded, result.Status);
        Assert.Equal(2, result.Tags!.Count);
        var mustard = result.Tags[0].Label;
        Assert.Equal((3.50m, UnitConstants.Gram, 14.58m, UnitConstants.Kilogram), (mustard.Price, mustard.Unit, mustard.UnitPriceLabel, mustard.UnitPriceBasis));
        Assert.NotNull(result.Tags[0].Box);
        var eggs = result.Tags[1].Label;
        Assert.Equal((2.60m, 6m), (eggs.Price, eggs.Quantity));
        Assert.Null(eggs.PriceType);
        Assert.NotNull(eggs.Confidence);
        Assert.Null(result.Tags[1].Box);
        Assert.Contains("priceType", dropped);
    }

    [Theory]
    [InlineData("2/10.00")]
    [InlineData("5.27¢")]
    [InlineData("3 for 5")]
    public void A_deal_or_a_cent_amount_is_not_taken_for_a_price(string price)
    {
        var result = ShelfAnswer.Parse("""{"tags":[{"nameRaw":"Milk","price":"PRICE"}]}""".Replace("PRICE", price));

        Assert.Null(Assert.Single(result.Tags!).Label.Price);
    }
}
