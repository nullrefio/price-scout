using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

/// <summary>Deposits, and a tag code that is not the package's. The three drink tags mirror what was read by eye from photos; no model transcribed them.</summary>
public class DepositTests : TestBase
{
    private const string Cola = "5000112694765";
    private const string SpriteTag = "5000112683059";
    private const string SpriteCan = "5000112694895";

    private readonly FakeLabelExtractor _extractor = new();
    private readonly MemoryPhotoStorage _photos = new();

    private static DbEntity.CaptureExtraction Tag(string name, string nameEn, string printed, string item) => new()
    {
        NameRaw = name,
        NameEn = nameEn,
        NameLanguage = "et",
        Quantity = 0.33m,
        Unit = UnitConstants.Litre,
        Price = 1.35m,
        CurrencyCode = "EUR",
        UnitPriceLabel = 4.09m,
        UnitPriceBasis = UnitConstants.Litre,
        UnitPriceText = "4,09 €/l",
        DepositText = "+PANT 0,10 €",
        TagDate = printed,
        ShelfCodes = [item],
    };

    private async Task<Guid> Upload(Guid storeId, Action<CaptureCreateModel> fill)
    {
        var model = new CaptureCreateModel
        {
            ClientCaptureId = Guid.NewGuid(),
            StoreId = storeId,
            ObservedAt = new LocalDateTime(2026, 12, 14, 11, 5),
            UtcOffsetMinutes = 120,
        };
        fill(model);
        return (await new CaptureService(Configuration(), _photos).Create(model, TestPhoto.Jpeg())).CaptureId;
    }

    private Task Run(Guid captureId, bool autoAccept = true)
        => new CaptureProcessorService(Configuration(), _extractor, _photos, new CaptureSettings { AutoAccept = autoAccept }).Process(captureId);

    private Task<CaptureModel> Read(Guid captureId) => new CaptureService(Configuration(), _photos).Get(captureId);

    private async Task<Guid> Arrange()
    {
        User.UserId = await AddContributor();
        return await AddStore();
    }

    [Theory]
    [InlineData("Karastusjook Lemon Coca-Cola 0,33l", "20.11.2026 07:10:51", "1376386")]
    [InlineData("Karastusjook Fanta apelsini 0,33l prk", "24.11.2026 13:27:19", "1354572")]
    [InlineData("Kar.jook Sprite sidr.-laimimaits. karb. 0,33l", "20.11.2026 07:10:51", "1367109")]
    public void Fit_ADrinkTag_HasItsDepositApartFromThePrice(string name, string printed, string item)
    {
        var read = Tag(name, "Soft drink", printed, item).Fit();

        Assert.Equal((0.10m, 1.35m, 4.09m), (read.DepositAmount!.Value, read.Price!.Value, read.UnitPriceLabel!.Value));
        Assert.Equal((printed, null, null), (read.TagDate, read.ValidUntil, read.PriceType));
        Assert.Equal([item], read.ShelfCodes!);
    }

    [Theory]
    [InlineData("+PANT 0,10 €", 0.10)]
    [InlineData("Pfand 0.25", 0.25)]
    [InlineData("CRV 5¢", 0.05)]
    [InlineData("PANT 0,00 €", null)]
    [InlineData("pant", null)]
    public void Fit_TheDepositText_GivesTheAmount(string text, double? expected)
    {
        var read = new DbEntity.CaptureExtraction { DepositText = text }.Fit();

        Assert.Equal((decimal?)expected, read.DepositAmount);
    }

    [Theory]
    [InlineData(1.35, true)]
    [InlineData(1.45, false)]
    public async Task Process_TheUnitPrice_IsCheckedAgainstThePriceWithoutDeposit(double price, bool matches)
    {
        var read = Tag("Coca-Cola", "Coca-Cola", "20.11.2026 07:10:51", "1376386");
        read.Price = (decimal)price;
        _extractor.Read(read);
        var id = await Upload(await Arrange(), x => x.ProductBarcode = Cola);

        await Run(id);

        Assert.Equal(matches, (await Read(id)).Status == CaptureStatusConstants.Accepted);
    }

    [Fact]
    public async Task Process_TheDeposit_GoesFromTheCaptureToTheObservation()
    {
        _extractor.Read(Tag("Coca-Cola", "Coca-Cola", "20.11.2026 07:10:51", "1376386"));
        var id = await Upload(await Arrange(), x => x.ScannedBarcode = Cola);

        await Run(id);

        var capture = await Read(id);
        Assert.Equal((0.10m, 1.35m), (capture.DepositAmount!.Value, capture.Price!.Value));
        await using var context = NewContext();
        var observation = await context.PriceObservation.SingleAsync();
        Assert.Equal((0.10m, 1.35m), (observation.DepositAmount!.Value, observation.Price));
    }

    [Fact]
    public async Task Update_ADepositOfZero_BeatsTheOneOnThePhoto()
    {
        _extractor.Read(Tag("Coca-Cola", "Coca-Cola", "20.11.2026 07:10:51", "1376386"));
        var id = await Upload(await Arrange(), x => x.ScannedBarcode = Cola);
        await Run(id, autoAccept: false);
        Assert.Equal(0.10m, (await Read(id)).DepositAmount);

        await new CaptureService(Configuration(), _photos).Update(id, new CaptureUpdateModel { ScannedBarcode = Cola, DepositAmount = 0 });
        await Run(id, autoAccept: false);

        Assert.Null((await Read(id)).DepositAmount);
        await using var context = NewContext();
        Assert.Null((await context.PriceObservation.SingleAsync()).DepositAmount);
    }

    [Fact]
    public async Task Process_TagAndProductBarcodesDiffer_WaitsForAChoice_EvenWithAutoAccept()
    {
        _extractor.Read(Tag("Sprite", "Sprite", "20.11.2026 07:10:51", "1367109"));
        var id = await Upload(await Arrange(), x =>
        {
            x.ScannedBarcode = SpriteTag;
            x.ProductBarcode = SpriteCan;
        });

        await Run(id);

        var capture = await Read(id);
        Assert.Equal(CaptureStatusConstants.NeedsReview, capture.Status);
        Assert.Equal([ProductIdentity.BarcodesDiffer(SpriteTag, SpriteCan)], capture.ReviewReasons);
    }

    [Theory]
    [InlineData(SpriteTag)]
    [InlineData(SpriteCan)]
    public async Task Update_AfterTheChoice_RecordsTheChosenProduct_AndLinksNoShelfCode(string chosen)
    {
        _extractor.Read(Tag("Sprite", "Sprite", "20.11.2026 07:10:51", "1367109"));
        var id = await Upload(await Arrange(), x =>
        {
            x.ScannedBarcode = SpriteTag;
            x.ProductBarcode = SpriteCan;
        });
        await Run(id);

        await new CaptureService(Configuration(), _photos).Update(id, new CaptureUpdateModel { ScannedBarcode = SpriteTag, ProductBarcode = chosen });
        await Run(id);

        var capture = await Read(id);
        Assert.Equal(CaptureStatusConstants.Accepted, capture.Status);
        Assert.Equal("0" + chosen, capture.ProductGtin);
        await using var context = NewContext();
        Assert.False(await context.ShelfCode.AnyAsync());
    }
}
