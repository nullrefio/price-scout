using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;
using SkiaSharp;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

/// <summary>A fixture that mirrors a Publix mayonnaise shelf: four large tags that can be read and six small ones that cannot.</summary>
public class ShelfCaptureServiceTests : TestBase
{
    private readonly FakeLabelExtractor _extractor = new();
    private readonly Guid _request = Guid.NewGuid();

    private static ShelfTag Large(string name, string size, decimal price, string badge, decimal? savings, string legibility = "clear") => new(
        new DbEntity.CaptureExtraction
        {
            NameRaw = name,
            Brand = "Publix",
            RawSize = size,
            OzKind = "fluid",
            Price = price,
            CurrencyCode = "USD",
            PriceBadge = badge,
            Savings = savings,
            Confidence = new() { NameRaw = "high", Price = "high" },
        },
        new TagBox(0.1, 0.5, 0.2, 0.2),
        legibility);

    private static List<ShelfTag> Mayonnaise() =>
    [
        Large("PUBLIX MAYONNAISE Squeeze", "22 OZ", 3.99m, "SAVE 1.66", 1.66m),
        Large("PUBLIX MAYONNAISE Real", "15 OZ", 3.99m, "LOW PRICE", null),
        Large("PUBLIX MAYONNAISE Lite", "30 OZ", 3.99m, "SAVE 2.20", 2.20m),
        Large("PUBLIX MAYONNAISE Real", "30 OZ", 3.99m, "SAVE 2.20", 2.20m, "partial"),
        .. new[] { 4.99m, 4.15m, 4.85m, 8.15m, 6.19m, 8.19m }.Select(x => new ShelfTag(new DbEntity.CaptureExtraction { Price = x }, null, "unreadable")),
    ];

    private static byte[] Photo(int width = 400, int height = 300)
    {
        using var bitmap = new SKBitmap(width, height);
        bitmap.Erase(SKColors.White);
        using var image = SKImage.FromBitmap(bitmap);
        using var data = image.Encode(SKEncodedImageFormat.Jpeg, 80);
        return data.ToArray();
    }

    /// <summary>The service with its processor, sharing one context as a request does.</summary>
    private ShelfCaptureService Shelf(CaptureSettings? settings = null, TagBarcodeSettings? tags = null)
    {
        var configuration = Configuration();
        return new ShelfCaptureService(configuration, _extractor, new CaptureProcessorService(configuration, _extractor, new MemoryPhotoStorage(), settings, tags), settings, tags);
    }

    private async Task<ShelfResultModel> Read(Guid storeId, int maxTags = 20)
    {
        var sut = Shelf(new CaptureSettings { ShelfMaxTags = maxTags });
        var model = new ShelfCreateModel { ClientRequestId = _request, StoreId = storeId, ObservedAt = new LocalDateTime(2026, 12, 14, 11, 5), UtcOffsetMinutes = 0 };
        return await sut.CreateShelf(model, Photo());
    }

    private async Task<Guid> Arrange()
    {
        User.UserId = await AddContributor();
        _extractor.Shelf = Mayonnaise();
        return await AddStore();
    }

    [Fact]
    public async Task CreateShelf_MakesOneWaitingCapturePerReadableTag()
    {
        var result = await Read(await Arrange());

        Assert.Equal((4, 6, 0), (result.Items.Count, result.SkippedUnreadable, result.SkippedOverLimit));
        Assert.All(result.Items, x =>
        {
            Assert.Equal(CaptureStatusConstants.NeedsReview, x.Capture.Status);
            Assert.Null(x.Capture.ProductGtin);
            Assert.NotNull(x.TagImage);
        });
        Assert.Equal(PriceTypeConstants.Promotion, result.Items[0].Capture.PriceType);
        Assert.NotEqual(PriceTypeConstants.Promotion, result.Items[1].Capture.PriceType);
        Assert.Equal("LOW PRICE", result.Items[1].Capture.Tag!.PriceBadge);
        Assert.Equal("confident", result.Items[0].Capture.FieldChecks["price"]);
        Assert.Equal("check", result.Items[3].Capture.FieldChecks["price"]);
        Assert.Equal(0, await NewContext().Product.CountAsync());
    }

    [Fact]
    public async Task CreateShelf_RecordsTheUploadSizeOnceForThePhoto()
    {
        await Read(await Arrange());

        var captures = await NewContext().Capture.ToListAsync();
        var counted = Assert.Single(captures, x => x.UploadedBytes is not null);
        Assert.Equal(Photo().Length, counted.UploadedBytes);
        Assert.True(counted.StoredBytes > 0);
        Assert.All(captures, x => Assert.Equal("shelf", x.UploadMode));
    }

    [Fact]
    public async Task CreateShelf_Repeated_MakesNothingTwice()
    {
        var storeId = await Arrange();
        await Read(storeId);

        var again = await Read(storeId);

        Assert.Equal(4, again.Items.Count);
        Assert.Equal(1, _extractor.ShelfCalls);
        Assert.Equal(4, await NewContext().Capture.CountAsync());
    }

    [Fact]
    public async Task CreateShelf_OverTheLimit_SaysHowManyWereLeft()
    {
        var result = await Read(await Arrange(), maxTags: 3);

        Assert.Equal((3, 1), (result.Items.Count, result.SkippedOverLimit));
    }

    /// <summary>Two sale tags side by side, as the model reports them: the current price large, "Tavahind" struck through.</summary>
    private const string SaleTags = """
        {"tags":[
          {"nameRaw":"GRISSINID NATURAALNE","brand":"SARANDREA","nameLanguage":"et","quantity":200,"unit":"Gram","price":5.49,"currencyCode":"EUR","priceType":"Regular",
           "unitPriceLabel":27.45,"unitPriceBasis":"Kilogram","regularPrice":6.79,"regularUnitPrice":33.95,"priceDateText":"Uus hind - 21.12.26",
           "printedBarcodes":[{"value":"8056459867505","place":"shelfTag"}],"box":{"x":0,"y":0,"width":0.5,"height":1},"legibility":"clear"},
          {"nameRaw":"GRISSINID VÕIGA","brand":"SARANDREA","nameLanguage":"et","quantity":200,"unit":"Gram","price":5.99,"currencyCode":"EUR","priceType":"Promotion",
           "unitPriceLabel":29.95,"unitPriceBasis":"Kilogram","regularPrice":7.49,"regularUnitPrice":37.45,"validUntil":"Uus hind - 21.12.26",
           "printedBarcodes":[{"value":"8056459867512","place":"shelfTag"}],"box":{"x":0.5,"y":0,"width":0.5,"height":1},"legibility":"clear"}
        ]}
        """;

    [Fact]
    public async Task CreateShelf_SaleTags_RecordTheSalePriceAndKeepTheRegularOne()
    {
        var storeId = await Arrange();
        _extractor.Shelf = [.. ShelfAnswer.Parse(SaleTags).Tags!];

        var result = await Read(storeId);

        Assert.Equal(
            [(5.49m, 6.79m, PriceTypeConstants.Promotion, "2026-12-21", "8056459867505"), (5.99m, 7.49m, PriceTypeConstants.Promotion, "2026-12-21", "8056459867512")],
            result.Items.Select(x => (x.Capture.Price!.Value, x.Capture.Tag!.RegularPrice!.Value, x.Capture.PriceType!.Value, x.Capture.Tag.PriceDate!, x.Capture.ScannedBarcode!)));
        // The date says neither when the price starts nor when it ends.
        Assert.All(result.Items, x => Assert.Equal((null, null), (x.Capture.Tag!.ValidFrom, x.Capture.Tag.ValidUntil)));
        Assert.All(result.Items, x => Assert.Equal("confident", x.Capture.FieldChecks["price"]));
    }

    [Fact]
    public async Task CreateShelf_StruckThroughPriceReadAsThePrice_IsSwappedAndDoubted()
    {
        var storeId = await Arrange();
        _extractor.Shelf = [new ShelfTag(new() { NameRaw = "Grissini", Quantity = 200, Unit = UnitConstants.Gram, Price = 6.79m, RegularPrice = 5.49m, UnitPriceLabel = 33.95m, RegularUnitPrice = 27.45m, Confidence = new() { Price = "high" } }, null, "clear")];

        var capture = (await Read(storeId)).Items[0].Capture;

        Assert.Equal((5.49m, 6.79m, 27.45m, "check"), (capture.Price, capture.Tag!.RegularPrice, capture.UnitPriceLabel, capture.FieldChecks["price"]));
    }

    [Fact]
    public async Task CreateShelf_RegularPriceThatDisagreesWithItsUnitPrice_IsToBeChecked()
    {
        var storeId = await Arrange();
        _extractor.Shelf = [new ShelfTag(new() { Quantity = 200, Unit = UnitConstants.Gram, Price = 5.49m, RegularPrice = 8.79m, UnitPriceLabel = 27.45m, RegularUnitPrice = 33.95m, Confidence = new() { Price = "high" } }, null, "clear")];

        Assert.Equal("check", (await Read(storeId)).Items[0].Capture.FieldChecks["price"]);
    }

    [Theory]
    [InlineData(ShelfFailure.TimedOut, "reading_timed_out", 504)]
    [InlineData(ShelfFailure.Unavailable, "reading_unavailable", 503)]
    [InlineData(ShelfFailure.Unusable, "reading_unusable", 502)]
    [InlineData(ShelfFailure.TooMany, "too_many_tags", 422)]
    public async Task CreateShelf_ReadingFailed_SaysWhy(ShelfFailure failure, string code, int status)
    {
        var storeId = await Arrange();
        _extractor.ShelfAnswerOverride = ShelfExtractionResult.Failed(failure);

        var thrown = await Assert.ThrowsAsync<ShelfException>(() => Read(storeId));

        Assert.Equal((code, status), (thrown.Code, thrown.Status));
        Assert.Equal(0, await NewContext().Capture.CountAsync());
    }

    [Fact]
    public async Task CreateShelf_ReadingNotSetUp_IsUnavailable()
    {
        var storeId = await Arrange();
        _extractor.ShelfAnswerOverride = new ShelfExtractionResult(LabelExtractionStatus.NotConfigured);

        Assert.Equal(ShelfException.ReadingUnavailable, (await Assert.ThrowsAsync<ShelfException>(() => Read(storeId))).Code);
    }

    [Theory]
    [InlineData(false, "No price tags were found")]
    [InlineData(true, "6 tags were seen")]
    public async Task CreateShelf_NothingReadable_SaysSo(bool sawTags, string expected)
    {
        var storeId = await Arrange();
        _extractor.Shelf = sawTags ? [.. Mayonnaise().Skip(4)] : [];

        var thrown = await Assert.ThrowsAsync<ShelfException>(() => Read(storeId));

        Assert.Equal(ShelfException.NoTags, thrown.Code);
        Assert.StartsWith(expected, thrown.Message);
    }

    [Theory]
    [InlineData("{\"tags\":\"none\"}")]
    [InlineData("{\"tags\":[\"not a tag\"]}")]
    public void Parse_AnswerThatCannotBeUsed_IsUnusable(string answer)
        => Assert.Equal((LabelExtractionStatus.Failed, ShelfFailure.Unusable), (ShelfAnswer.Parse(answer).Status, ShelfAnswer.Parse(answer).Failure!.Value));

    [Fact]
    public void FailureOf_TellsATimeOutFromARefusal()
        => Assert.Equal(
            (ShelfFailure.TimedOut, ShelfFailure.Unavailable, ShelfFailure.Unusable),
            (ShelfExtractionResult.FailureOf(new TaskCanceledException()), ShelfExtractionResult.FailureOf(new HttpRequestException()), ShelfExtractionResult.FailureOf(new System.Text.Json.JsonException())));

    [Theory]
    [InlineData(true, "photo_too_large")]
    [InlineData(false, "photo_unreadable")]
    public async Task CreateShelf_PhotoThatCannotBeRead_SaysWhy(bool tooLarge, string code)
    {
        var storeId = await Arrange();
        var sut = Shelf();
        var model = new ShelfCreateModel { ClientRequestId = _request, StoreId = storeId, ObservedAt = new LocalDateTime(2026, 12, 14, 11, 5), UtcOffsetMinutes = 0 };
        var photo = tooLarge ? new byte[CaptureService.PhotoMaxBytes + 1] : [1, 2, 3];

        Assert.Equal(code, (await Assert.ThrowsAsync<ShelfException>(() => sut.CreateShelf(model, photo))).Code);
    }

    [Fact]
    public async Task CreateShelf_AtTheLimit_SaysTheLimit()
    {
        Assert.Equal(4, (await Read(await Arrange(), maxTags: 4)).TagLimit);
    }

    /// <summary>The server runs Linux, and the tests may not: without this file the shelf route fails there and nowhere else.</summary>
    [Fact]
    public void Build_CarriesTheImageLibraryForTheServer()
        => Assert.True(File.Exists(Path.Combine(AppContext.BaseDirectory, "runtimes", "linux-x64", "native", "libSkiaSharp.so")));

    [Fact]
    public async Task Get_ACaptureWithoutACode_SuggestsAtMostTwoProductsOfThatSizeAndName()
    {
        var storeId = await Arrange();
        await using (var context = NewContext())
        {
            foreach (var (gtin, name, quantity) in new[]
            {
                ("00041415000018", "Mayonnaise Squeeze", 650m),
                ("00041415000025", "Publix Mayonnaise Squeeze", 1000m), // another size
                ("00041415000032", "Publix Ketchup", 650m),             // another product
            })
            {
                context.Product.Add(new DbEntity.Product { Gtin = gtin, NameRaw = name, Brand = "Publix", Quantity = quantity, Unit = UnitConstants.Millilitre });
            }

            await context.SaveChangesAsync();
        }

        var item = (await Read(storeId)).Items[0];
        var capture = await new CaptureService(Configuration(), new MemoryPhotoStorage()).Get(item.Capture.CaptureId);

        // 22 fl oz is 650.62 ml.
        Assert.Equal("Mayonnaise Squeeze", Assert.Single(capture.Suggestions).Name);
        Assert.Null(capture.ProductGtin);
    }

    // Five tags on an Estonian shelf, as read by eye from the photo of it.
    private static readonly (string Name, decimal Price, decimal Size, decimal UnitPrice, string Ean)[] s_drinks =
    [
        ("MUSTSÕSTRA-KADAKA FUNKTSIOONALNE JOOK", 2.23m, 250, 8.92m, "4744317010166"),
        ("MATCHA-KARDEMON FUNKTSIOONALNE JOOK", 2.23m, 250, 8.92m, "4744317010142"),
        ("ÕUNALIMONAAD MAHE", 1.59m, 250, 6.36m, "4744317012115"),
        ("VERIAPELSINI LIMONAAD MAHE", 1.59m, 250, 6.36m, "4744317012146"),
        ("NATURALI ARANCIATA ROSSA", 1.49m, 330, 4.52m, "8002270626883"),
    ];

    private void Drinks(params int[] unread)
    {
        _extractor.Boxes = [.. s_drinks.Select((_, i) => new TagBox(i * 0.2, 0.6, 0.18, 0.12))];
        var tag = 0;
        var failures = 0;
        _extractor.Result = _ =>
        {
            // A failed read is tried once more before the next tag.
            if (unread.Contains(tag))
            {
                if (++failures % 2 == 0)
                {
                    tag++;
                }

                return new LabelExtractionResult(LabelExtractionStatus.Failed);
            }

            var drink = s_drinks[tag++];
            return new LabelExtractionResult(LabelExtractionStatus.Succeeded, new()
                {
                    NameRaw = drink.Name,
                    Quantity = drink.Size,
                    Unit = UnitConstants.Millilitre,
                    Price = drink.Price,
                    CurrencyCode = "EUR",
                    DepositAmount = 0.10m,
                    UnitPriceLabel = drink.UnitPrice,
                    UnitPriceBasis = UnitConstants.Litre,
                    PrintedBarcodes = [new() { Value = drink.Ean, Place = "shelfTag" }],
                });
        };
    }

    [Fact]
    public async Task CreateShelf_ReadsEachFoundTagByItself_InOrder()
    {
        var store = await Arrange();
        Drinks();

        var result = await Read(store);

        Assert.Equal((5, 0), (_extractor.Calls, _extractor.ShelfCalls));
        Assert.Equal(s_drinks.Select(x => x.Ean), result.Items.Select(x => x.Capture.ScannedBarcode));
        Assert.Equal(s_drinks.Select(x => (decimal?)x.Price), result.Items.Select(x => x.Capture.Price));
        // Ready to verify, as a photo of each tag would be: the code on the tag names the product.
        Assert.All(result.Items, x => Assert.Equal(CaptureStatusConstants.AwaitingVerification, x.Capture.Status));
        Assert.All(result.Items, x => Assert.Empty(x.Capture.ReviewReasons));
        // The deposit is beside the price, never in it.
        Assert.All(result.Items, x => Assert.Equal(0.10m, x.Capture.DepositAmount));
        Assert.All(s_drinks, x => Assert.Equal(x.UnitPrice, Math.Round(x.Price / (x.Size / 1000), 2)));
        Assert.All(s_drinks, x => Assert.True(IsEan13(x.Ean), x.Ean));
    }

    [Fact]
    public async Task CreateShelf_OneTagThatCannotBeRead_DoesNotCostTheOthers()
    {
        var store = await Arrange();
        Drinks(unread: 2);

        var result = await Read(store);

        Assert.Equal((4, 1), (result.Items.Count, result.SkippedUnreadable));
    }

    [Fact]
    public async Task CreateShelf_EveryReadFailing_IsReadingUnavailable()
    {
        var store = await Arrange();
        Drinks(0, 1, 2, 3, 4);

        Assert.Equal(ShelfException.ReadingUnavailable, (await Assert.ThrowsAsync<ShelfException>(() => Read(store))).Code);
    }

    [Fact]
    public async Task CreateShelf_NoTagsFound_ReadsThePhotoWhole()
    {
        var store = await Arrange();

        var result = await Read(store);

        Assert.Equal((0, 1), (_extractor.Calls, _extractor.ShelfCalls));
        Assert.Equal(4, result.Items.Count);
    }

    private static bool IsEan13(string code)
        => code.Length == 13 && code.Select((c, i) => (c - '0') * (i % 2 == 0 ? 1 : 3)).Sum() % 10 == 0;
}
