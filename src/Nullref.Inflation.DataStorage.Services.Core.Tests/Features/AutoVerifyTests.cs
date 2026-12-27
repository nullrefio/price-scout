using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class AutoVerifyTests : TestBase
{
    private readonly FakeLabelExtractor _extractor = new();
    private readonly MemoryPhotoStorage _photos = new();

    /// <summary>A tag whose barcode is a product's, as a new reading each time.</summary>
    private static DbEntity.CaptureExtraction CleanTag() => Samples.All().Select(x => x.Extraction).First(x => Gtin.IsProductCode(x.Gtin));

    private async Task<Guid> Upload(bool autoVerify = true, bool scanned = true, Action<DbEntity.CaptureExtraction>? change = null)
    {
        User.UserId = await AddContributor();
        var storeId = await AddStore();
        var read = CleanTag();
        var gtin = read.Gtin;
        change?.Invoke(read);
        _extractor.Read(read);
        var model = new CaptureCreateModel
        {
            ClientCaptureId = Guid.NewGuid(),
            StoreId = storeId,
            ObservedAt = new LocalDateTime(2026, 12, 14, 11, 5),
            UtcOffsetMinutes = 120,
            ScannedBarcode = scanned ? gtin : null,
            AutoVerify = autoVerify,
        };
        return (await new CaptureService(Configuration(), _photos).Create(model, TestPhoto.Jpeg())).CaptureId;
    }

    private Task Run(Guid captureId) => new CaptureProcessorService(Configuration(), _extractor, _photos).Process(captureId);

    private Task<CaptureModel> Read(Guid captureId) => new CaptureService(Configuration(), _photos).Get(captureId);

    private Task<int> Observations() => NewContext().PriceObservation.CountAsync();

    [Fact]
    public async Task AClearReading_IsRecordedWithoutVerify_AndOnlyOnce()
    {
        var id = await Upload();

        await Run(id);
        await Run(id);

        var capture = await Read(id);
        Assert.Equal(CaptureStatusConstants.Accepted, capture.Status);
        Assert.True(capture.VerifiedAutomatically);
        Assert.Equal(1, await Observations());
    }

    [Fact]
    public async Task WithTheSettingOff_AClearReadingWaits()
    {
        var id = await Upload(autoVerify: false);

        await Run(id);

        await AssertWaits(id);
    }

    [Fact]
    public async Task ADoubtfulPrice_Waits()
    {
        var id = await Upload(change: x => x.Confidence = new DbEntity.ExtractionConfidence { Price = "low" });

        await Run(id);

        await AssertWaits(id);
    }

    [Fact]
    public async Task ANumberOnlyTheModelRead_IsRecorded_WhenItIsAValidProductCode()
    {
        var id = await Upload(scanned: false);

        await Run(id);

        await AssertRecorded(id);
    }

    [Fact]
    public async Task ASaleWithADateOnTheTag_IsRecorded()
    {
        var id = await Upload(change: x =>
        {
            x.PriceType = PriceTypeConstants.Promotion;
            x.PriceDateText = "01.12.2026";
        });

        await Run(id);

        await AssertRecorded(id);
    }

    private async Task AssertRecorded(Guid id)
    {
        var capture = await Read(id);
        Assert.Equal(CaptureStatusConstants.Accepted, capture.Status);
        Assert.True(capture.VerifiedAutomatically);
        Assert.Equal(1, await Observations());
    }

    private async Task AssertWaits(Guid id)
    {
        var capture = await Read(id);
        Assert.NotEqual(CaptureStatusConstants.Accepted, capture.Status);
        Assert.False(capture.VerifiedAutomatically);
        Assert.Equal(0, await Observations());
    }
}
