using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

/// <summary>Chains whose shelf tags are verified to print the product's own barcode.</summary>
public class TagBarcodeTests : TestBase
{
    private const string Cola = "5000112694765";
    private const string Fanta = "5000112683073";
    private const string ShopCode = "2012345678903";

    private static readonly TagBarcodeSettings s_tags = new() { VerifiedChains = [new() { Chain = "Rimi", CountryCode = "EE" }] };

    private readonly FakeLabelExtractor _extractor = new();
    private readonly MemoryPhotoStorage _photos = new();

    private async Task<Guid> Upload(Guid storeId, string scanned, string? product = null)
    {
        var model = new CaptureCreateModel
        {
            ClientCaptureId = Guid.NewGuid(),
            StoreId = storeId,
            ObservedAt = new LocalDateTime(2026, 12, 14, 11, 5),
            UtcOffsetMinutes = 120,
            ScannedBarcode = scanned,
            ProductBarcode = product,
            Price = 1.35m,
            CurrencyCode = "EUR",
            Name = "Coca-Cola",
            Quantity = 0.33m,
            Unit = UnitConstants.Litre,
        };
        return (await new CaptureService(Configuration(), _photos).Create(model, [])).CaptureId;
    }

    private async Task<CaptureModel> Run(Guid captureId, TagBarcodeSettings? tags = null)
    {
        await new CaptureProcessorService(Configuration(), _extractor, _photos, new CaptureSettings { AutoAccept = true }, tags ?? s_tags).Process(captureId);
        return await new CaptureService(Configuration(), _photos, s_tags).Get(captureId);
    }

    private async Task<Guid> Arrange(string? chain)
    {
        User.UserId = await AddContributor();
        return await AddStore(chain: chain);
    }

    /// <summary>A shelf code of this chain that names Fanta, though it is the Cola's own barcode.</summary>
    private async Task LinkColaCodeToFanta()
    {
        await using var context = NewContext();
        var product = new DbEntity.Product { Gtin = "0" + Fanta, NameRaw = "Fanta", Quantity = 0.33m, Unit = UnitConstants.Litre };
        context.Product.Add(product);
        context.ShelfCode.Add(new DbEntity.ShelfCode { Code = "0" + Cola, ScopeKey = "chain:EE:RIMI", CountryCode = "EE", Chain = "RIMI", Product = product, ConfirmationCount = 1 });
        await context.SaveChangesAsync();
    }

    [Theory]
    [InlineData("Rimi", "x", "EE", true)]
    [InlineData(" RIMI ", "x", "ee", true)]
    [InlineData("Rimi Eesti Food", "x", "EE", true)]
    [InlineData(null, "Rimi Express", "EE", true)]
    [InlineData(null, "Rimi Hyper", "EE", true)]
    [InlineData(null, "Rimi Super", "EE", true)]
    [InlineData("Rimi", "x", "LV", false)]
    [InlineData(null, "Rimini Pizza", "EE", false)]
    [InlineData(null, "Mini Rimi", "EE", false)]
    [InlineData("Walmart", "Walmart Supercenter", "US", false)]
    [InlineData("Target", "Target", "US", false)]
    [InlineData(null, "TEST store", "EE", false)]
    public void IsVerified_TakesTheChainOrNameAndTheCountry(string? chain, string name, string country, bool expected)
        => Assert.Equal(expected, s_tags.IsVerified(chain, name, country));

    [Theory]
    [InlineData("Rimi", true)]
    [InlineData("Selver", false)]
    public async Task Process_AValidTagCode_IsTheVerifiedProductCode(string chain, bool verified)
    {
        var capture = await Run(await Upload(await Arrange(chain), Cola));

        // A new tag code is a new product at any chain; the flag is what differs.
        Assert.Equal((CaptureStatusConstants.Accepted, "0" + Cola, verified), (capture.Status, capture.ProductGtin, capture.TagBarcodeIsProductCode));
    }

    [Fact]
    public async Task Process_ATagCodeAloneAtAVerifiedChain_IsTheProductAndNotEvidenceOfAMatch()
    {
        var capture = await Run(await Upload(await Arrange("Rimi"), "5000112694765"));

        Assert.Equal(("05000112694765", null, true), (capture.ProductGtin, capture.ProductBarcode, capture.TagBarcodeIsProductCode));
        Assert.Equal(0, await NewContext().TagBarcodeEvidence.CountAsync());
    }

    [Fact]
    public async Task Process_AtAVerifiedChain_TheTagCodeBeatsAShopsOwnLinkForIt()
    {
        var storeId = await Arrange("Rimi");
        await LinkColaCodeToFanta();

        var capture = await Run(await Upload(storeId, Cola));

        Assert.Equal("0" + Cola, capture.ProductGtin);
    }

    [Fact]
    public async Task Process_AtAnUnverifiedChain_ALinkStillDecides()
    {
        var storeId = await Arrange("Rimi");
        await LinkColaCodeToFanta();

        // The same chain and link, in a run where nothing is listed as verified.
        var capture = await Run(await Upload(storeId, Cola), new TagBarcodeSettings());

        Assert.Equal("0" + Fanta, capture.ProductGtin);
    }

    [Fact]
    public async Task Process_AShopCodeAtAVerifiedChain_StillNeedsTheProduct()
    {
        var capture = await Run(await Upload(await Arrange("Rimi"), ShopCode));

        Assert.Equal((CaptureStatusConstants.NeedsReview, null), (capture.Status, capture.ProductGtin));
        Assert.Equal([ProductIdentity.UnknownShelfCode(ShopCode)], capture.ReviewReasons);
    }

    [Fact]
    public async Task Process_DifferingCodesAtAVerifiedChain_StillWaitForAChoice()
    {
        var capture = await Run(await Upload(await Arrange("Rimi"), Cola, Fanta));

        Assert.Equal(CaptureStatusConstants.NeedsReview, capture.Status);
        Assert.Contains(ProductIdentity.BarcodesDiffer(Cola, Fanta), capture.ReviewReasons);
    }

    [Fact]
    public async Task Create_ABarcodeAlone_IsTakenAndWaitsForItsPrice()
    {
        var storeId = await Arrange("Rimi");
        var created = await new CaptureService(Configuration(), _photos).Create(new CaptureCreateModel
        {
            ClientCaptureId = Guid.NewGuid(),
            StoreId = storeId,
            ObservedAt = new LocalDateTime(2026, 12, 14, 11, 5),
            UtcOffsetMinutes = 120,
            ScannedBarcode = Cola,
        }, []);

        var capture = await Run(created.CaptureId);

        Assert.Equal((CaptureStatusConstants.NeedsReview, "0" + Cola, "EE"), (capture.Status, capture.ProductGtin, capture.StoreCountryCode));
        Assert.Contains("No price was entered or read from the label.", capture.ReviewReasons);
    }

    [Theory]
    [InlineData("Rimi", true)]
    [InlineData("Walmart", false)]
    public async Task Stores_CarryTheFlag(string chain, bool verified)
    {
        await Arrange(chain);
        var sut = new StoreService(Configuration(), s_tags);

        var nearby = await sut.GetNearby(new NearbyStoreQueryModel { Latitude = 59.437, Longitude = 24.7536 });

        Assert.Equal(verified, Assert.Single(nearby.Items).TagBarcodeIsProductCode);
    }
}
