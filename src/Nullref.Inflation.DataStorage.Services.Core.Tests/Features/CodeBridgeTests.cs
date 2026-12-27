using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

/// <summary>Shop codes printed on tags (Target DPCI, Walmart item number) tied to UPCs.</summary>
public class CodeBridgeTests : TestBase
{
    private const string Upc = "078742352206";
    private const string Gtin14 = "00078742352206";
    private const string OtherUpc = "078742351872";
    private const string Item = "575532287";

    private static readonly CodeLookupSettings s_codes = new()
    {
        Enabled = true,
        Chains = [new() { Chain = "Walmart", CountryCode = "US" }, new() { Chain = "Target", CountryCode = "US" }],
    };

    private readonly FakeLabelExtractor _extractor = new();
    private readonly MemoryPhotoStorage _photos = new();

    [Theory]
    [InlineData("Target", "207-21-0008", "207210008")]
    [InlineData("Target", "810043723", null)]
    [InlineData("Walmart", "575532287", "575532287")]
    [InlineData("Walmart", "1871362830", null)]
    [InlineData("Walmart", "03-6283", null)]
    [InlineData("Rimi", "575532287", null)]
    public void Normalize(string chain, string printed, string? expected)
        => Assert.Equal(expected, CodeLookupSettings.Normalize(chain, printed));

    private CodeBridgeService Bridges(CodeLookupSettings? codes = null) => new(Configuration(), codes ?? s_codes);

    private async Task<Guid> Arrange(string chain = "Walmart Supercenter")
    {
        User.UserId = await AddContributor();
        return await AddStore(chain: chain, countryCode: "US");
    }

    /// <summary>Uploads a photo whose tag prints <paramref name="code"/>, and processes it.</summary>
    private async Task<(Guid Id, Guid ClientId)> Capture(Guid storeId, string code, string? productBarcode = null)
    {
        var id = await AddPhotoCapture(storeId, productBarcode);
        _extractor.Result = _ => new LabelExtractionResult(LabelExtractionStatus.Succeeded, new DbEntity.CaptureExtraction
        {
            NameRaw = "Item",
            Quantity = 1,
            Unit = UnitConstants.Piece,
            Price = 1.98m,
            CurrencyCode = "USD",
            ShelfCodes = [code],
        });
        await Process(id);
        return (id, (await Saved(id)).ClientCaptureId);
    }

    private async Task<Guid> AddPhotoCapture(Guid storeId, string? productBarcode)
    {
        var context = NewContext();
        var capture = new DbEntity.Capture
        {
            ContributorId = User.UserId,
            ClientCaptureId = Guid.NewGuid(),
            StoreId = storeId,
            ObservedAt = Dates.CurrentDate,
            Status = CaptureStatusConstants.Pending,
            ProductBarcode = productBarcode,
        };
        capture.PhotoPath = await _photos.Save(capture.Id, Dates.CurrentDate, TestPhoto.Jpeg());
        context.Capture.Add(capture);
        await context.SaveChangesAsync();
        return capture.Id;
    }

    private Task Process(Guid id) => new CaptureProcessorService(Configuration(), _extractor, _photos, new CaptureSettings(), codes: s_codes).Process(id);

    private Task<DbEntity.Capture> Saved(Guid id) => NewContext().Capture.FirstAsync(x => x.Id == id);

    private static CodeBridgeReportModel Report(Guid storeId, Guid clientId, string? gtin = Upc, string item = Item) => new()
    {
        ClientCaptureId = clientId,
        StoreId = storeId,
        Code = item,
        Gtin = gtin,
        Evidence = "https://www.walmart.com/ip/some-item/" + item,
    };

    [Fact]
    public async Task Report_AfterTheReading_DecidesAgainAndHolds()
    {
        var storeId = await Arrange();
        var (id, clientId) = await Capture(storeId, Item);
        Assert.Equal(CaptureStatusConstants.NeedsReview, (await Saved(id)).Status);

        var row = await Bridges().Report(Report(storeId, clientId));
        await Process(id);

        Assert.Equal(("chain:US:WALMART", Gtin14, CodeBridgeSourceConstants.WalmartPage), (row.ScopeKey, row.Gtin, row.Source));
        var capture = await Saved(id);
        Assert.Equal((CaptureStatusConstants.AwaitingVerification, Gtin14), (capture.Status, capture.ProductGtin));
    }

    [Fact]
    public async Task Report_WhatIsKnownStands()
    {
        var storeId = await Arrange();
        var (_, clientId) = await Capture(storeId, Item);
        await Bridges().Report(Report(storeId, clientId));

        var row = await Bridges().Report(Report(storeId, clientId, OtherUpc));

        Assert.Equal(Gtin14, row.Gtin);
    }

    [Fact]
    public async Task Report_NotFound_IsReplacedByAUpc()
    {
        var storeId = await Arrange();
        var (_, clientId) = await Capture(storeId, Item);
        Assert.Null((await Bridges().Report(Report(storeId, clientId, null))).Gtin);

        Assert.Equal(Gtin14, (await Bridges().Report(Report(storeId, clientId))).Gtin);
    }

    [Fact]
    public async Task Report_ATargetDpci_IsKeptUnderItsOwnChain()
    {
        var storeId = await Arrange("Target");
        var (id, clientId) = await Capture(storeId, "207-21-0008");
        Assert.Equal(CaptureStatusConstants.NeedsReview, (await Saved(id)).Status);

        var report = Report(storeId, clientId, item: "207-21-0008");
        report.Evidence = "207-21-0008-13276134";
        var row = await Bridges().Report(report);
        await Process(id);

        Assert.Equal(("chain:US:TARGET", Gtin14, CodeBridgeSourceConstants.TargetPage), (row.ScopeKey, row.Gtin, row.Source));
        var capture = await Saved(id);
        Assert.Equal((CaptureStatusConstants.AwaitingVerification, Gtin14), (capture.Status, capture.ProductGtin));
    }

    [Fact]
    public async Task Report_AWrongChainEvidenceIsRefused()
    {
        var storeId = await Arrange("Target");
        var (_, clientId) = await Capture(storeId, "207-21-0008");
        var report = Report(storeId, clientId, item: "207-21-0008");
        report.Evidence = "https://www.walmart.com/ip/some-item/207210008";

        await Assert.ThrowsAsync<RequestValidationException>(() => Bridges().Report(report));
    }

    [Fact]
    public async Task Report_IsRefused_ForABadCodeAPageOrAChain()
    {
        var storeId = await Arrange();
        var (_, clientId) = await Capture(storeId, Item);
        var bad = Report(storeId, clientId, "078742352200");
        var elsewhere = Report(storeId, clientId);
        elsewhere.Evidence = "https://www.walmart.com/ip/10448311";

        await Assert.ThrowsAsync<RequestValidationException>(() => Bridges().Report(bad));
        await Assert.ThrowsAsync<RequestValidationException>(() => Bridges().Report(elsewhere));
        await Assert.ThrowsAsync<RequestValidationException>(() => Bridges(new CodeLookupSettings()).Report(Report(storeId, clientId)));
        await Assert.ThrowsAsync<EntityNotFoundException>(() => Bridges().Report(Report(storeId, Guid.NewGuid())));
    }

    [Fact]
    public async Task PackageScan_TeachesTheCode_AndReplacesAPage()
    {
        var storeId = await Arrange();
        var (_, clientId) = await Capture(storeId, Item);
        await Bridges().Report(Report(storeId, clientId, OtherUpc));

        var (scanned, _) = await Capture(storeId, Item, Upc);
        await Verify(scanned);

        var row = await NewContext().CodeBridge.FirstAsync();
        Assert.Equal((Gtin14, CodeBridgeSourceConstants.PackageScan), (row.Gtin, row.Source));
    }

    [Fact]
    public async Task PackageScan_ATargetDpci_IdentifiesTheNextCapture()
    {
        var storeId = await Arrange("Target");
        var (first, _) = await Capture(storeId, "207-21-0008", Upc);
        await Verify(first);

        var (next, _) = await Capture(storeId, "207-21-0008");

        var capture = await Saved(next);
        Assert.Equal((CaptureStatusConstants.AwaitingVerification, Gtin14), (capture.Status, capture.ProductGtin));
    }

    /// <summary>The person presses Verify, unchanged.</summary>
    private async Task Verify(Guid id)
    {
        await using (var context = NewContext())
        {
            var capture = await context.Capture.FirstAsync(x => x.Id == id);
            capture.Status = CaptureStatusConstants.Pending;
            capture.Attempts = 0;
            await context.SaveChangesAsync();
        }

        await Process(id);
    }
}
