using System.Text.Json;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

/// <summary>Reading both barcodes from one photo, and learning which chains print the product's own.</summary>
public class TagEvidenceTests : TestBase
{
    private const string Cola = "5000112694765";
    private const string Fanta = "5000112683073";
    private const string BadCheckDigit = "5000112694760";

    private static readonly TagBarcodeSettings s_tags = new() { AutoTrust = new() { MinMatches = 3, MaxMismatchRate = 0.25, MinContributors = 1 } };

    private TagBarcodeSettings _tags = s_tags;
    private readonly FakeLabelExtractor _extractor = new();
    private readonly MemoryPhotoStorage _photos = new();

    private static DbEntity.DetectedBarcode Detected(string value, double top = 0) => new() { Value = value, Format = "ean13", Top = top, Width = 100, Height = 40 };

    private static DbEntity.PrintedBarcode OnTag(string value) => new() { Value = value, Place = DbEntity.PrintedBarcode.ShelfTag };

    private static DbEntity.PrintedBarcode OnPackage(string value) => new() { Value = value, Place = DbEntity.PrintedBarcode.ProductPackage };

    [Fact]
    public void Resolve_TheCanIsReadFromItsPrintedDigits()
        => Assert.Equal((Cola, Cola), BarcodeReading.Resolve(Cola, null, [Detected(Cola)], [OnTag(Cola), OnPackage("5 000112 694765")]));

    [Fact]
    public void Resolve_ADigitWithABadCheckDigit_IsNotUsed()
        => Assert.Equal((Cola, (string?)null), BarcodeReading.Resolve(Cola, null, [Detected(Cola)], [OnPackage(BadCheckDigit)]));

    [Fact]
    public void Resolve_TheOnlyCodeSeenOnThePackage_IsNotTheTags()
        => Assert.Equal(((string?)null, Cola), BarcodeReading.Resolve(Cola, null, [Detected(Cola)], [OnPackage(Cola)]));

    [Fact]
    public void Resolve_TwoDecodedCodesWithNoPositions_AreTagAndPackage()
    {
        Assert.Equal((Cola, Fanta), BarcodeReading.Resolve(Cola, null, [Detected(Cola), Detected(Fanta, 500)], null));
        Assert.Equal((Cola, Cola), BarcodeReading.Resolve(Cola, null, [Detected(Cola), Detected(Cola, 500)], null));
    }

    [Fact]
    public void Resolve_WhatThePhoneSent_IsKept()
        => Assert.Equal((Cola, Fanta), BarcodeReading.Resolve(Cola, Fanta, null, [OnTag(Fanta), OnPackage(Cola)]));

    [Fact]
    public void Parse_DropsWhatCannotBeRead()
    {
        Assert.Null(DetectedBarcodes.Parse("not json"));
        Assert.Null(DetectedBarcodes.Parse("[null,{\"value\":\"\"}]"));
        Assert.Equal(Cola, Assert.Single(DetectedBarcodes.Parse($"[{{\"value\":\"{Cola}\",\"left\":1.5}}]")!).Value);
    }

    private async Task<Guid> Arrange(string chain = "Walmart")
    {
        User.UserId = await AddContributor();
        return await AddStore(chain: chain);
    }

    private CaptureService Captures() => new(Configuration(), _photos, _tags);

    private Task Process(Guid captureId) => new CaptureProcessorService(Configuration(), _extractor, _photos, new CaptureSettings(), _tags).Process(captureId);

    private void TheReaderSees(params DbEntity.PrintedBarcode[] printed)
        => _extractor.Result = _ => new LabelExtractionResult(LabelExtractionStatus.Succeeded, new DbEntity.CaptureExtraction
        {
            NameRaw = "Coca-Cola",
            Quantity = 0.33m,
            Unit = UnitConstants.Litre,
            Price = 1.35m,
            CurrencyCode = "EUR",
            PrintedBarcodes = [.. printed],
        });

    private async Task<CaptureModel> Upload(Guid storeId, string? scanned, string? product = null)
    {
        var model = new CaptureCreateModel
        {
            ClientCaptureId = Guid.NewGuid(),
            StoreId = storeId,
            ObservedAt = new LocalDateTime(2026, 12, 14, 11, 5),
            UtcOffsetMinutes = 120,
            ScannedBarcode = scanned,
            ProductBarcode = product,
            DetectedBarcodes = scanned is null ? null : JsonSerializer.Serialize(new[] { Detected(scanned) }, new JsonSerializerOptions(JsonSerializerDefaults.Web)),
        };
        var created = await Captures().Create(model, TestPhoto.Jpeg());
        await Process(created.CaptureId);
        return await Captures().Get(created.CaptureId);
    }

    /// <summary>Sends back what Verify was shown.</summary>
    private async Task<CaptureModel> Verify(CaptureModel shown, string? tag = null, string? product = null)
    {
        await Captures().Update(shown.CaptureId, new CaptureUpdateModel
        {
            ScannedBarcode = tag ?? shown.ScannedBarcode,
            ProductBarcode = product ?? shown.ProductBarcode,
            Price = shown.Price,
            CurrencyCode = shown.CurrencyCode,
            Name = shown.Name,
            Quantity = shown.Quantity,
            Unit = shown.Unit,
        });
        await Process(shown.CaptureId);
        return await Captures().Get(shown.CaptureId);
    }

    private async Task<DbEntity.TagBarcodeEvidence?> Evidence()
    {
        await using var context = NewContext();
        return await context.TagBarcodeEvidence.AsNoTracking().SingleOrDefaultAsync();
    }

    [Fact]
    public async Task Process_FillsTheProductBarcodeAndSaysWhereEachCameFrom()
    {
        TheReaderSees(OnTag(Cola), OnPackage(Cola));

        var capture = await Upload(await Arrange(), Cola);

        Assert.Equal((CaptureStatusConstants.AwaitingVerification, Cola, Cola, true), (capture.Status, capture.ScannedBarcode, capture.ProductBarcode, capture.BarcodesMatch));
        Assert.Equal((BarcodeReading.Decoded, BarcodeReading.Decoded), (capture.TagBarcodeSource, capture.ProductBarcodeSource));
        // Nothing counts until the person verifies.
        Assert.Null(await Evidence());
    }

    [Fact]
    public async Task Process_ACodeOnlyTheReaderSaw_IsMarkedAsPrintedDigits()
    {
        TheReaderSees(OnPackage(Cola));

        var capture = await Upload(await Arrange(), null);

        Assert.Equal((Cola, BarcodeReading.PrintedDigits), (capture.ProductBarcode, capture.ProductBarcodeSource));
    }

    [Fact]
    public async Task Verify_TrustsAChainOnlyAfterEnoughMatches_AndTheFlagFollows()
    {
        var storeId = await Arrange();
        TheReaderSees(OnTag(Cola), OnPackage(Cola));

        for (var i = 1; i <= 2; i++)
        {
            var verified = await Verify(await Upload(storeId, Cola));
            Assert.Equal(CaptureStatusConstants.Accepted, verified.Status);
            Assert.False(verified.TagBarcodeIsProductCode);
        }

        var waiting = await Upload(storeId, Cola);
        Assert.Equal("Walmart: tag barcode matched the product (2 of 3 needed).", waiting.TagBarcodeEvidence);

        Assert.True((await Verify(waiting)).TagBarcodeIsProductCode);
        var row = (await Evidence())!;
        Assert.Equal((3, 0, 1, "chain:EE:WALMART"), (row.Matches, row.Mismatches, row.Contributors, row.ScopeKey));
        Assert.NotNull(row.TrustedAt);
    }

    [Fact]
    public async Task Verify_LaterMismatches_WithdrawTheTrust()
    {
        var storeId = await Arrange();
        TheReaderSees(OnTag(Cola), OnPackage(Cola));
        for (var i = 0; i < 3; i++)
        {
            await Verify(await Upload(storeId, Cola));
        }

        TheReaderSees(OnTag(Cola), OnPackage(Fanta));
        var differing = await Upload(storeId, Cola);
        Assert.Contains(ProductIdentity.BarcodesDiffer(Cola, Fanta), differing.ReviewReasons);
        Assert.True((await Verify(differing)).TagBarcodeIsProductCode);

        // "Use the tag's code" sends two equal codes, but the photo showed two different ones.
        var second = await Upload(storeId, Cola);
        var after = await Verify(second, product: Cola);

        Assert.False(after.TagBarcodeIsProductCode);
        var row = (await Evidence())!;
        Assert.Equal((3, 2, (DateTime?)null), (row.Matches, row.Mismatches, row.TrustedAt));
    }

    [Fact]
    public async Task Verify_WithNoPackageCode_IsNoEvidence()
    {
        TheReaderSees(OnTag(Cola));

        await Verify(await Upload(await Arrange(), Cola));

        Assert.Null(await Evidence());
    }

    [Fact]
    public async Task DeletingAContributor_KeepsTheCountsAndForgetsWho()
    {
        var storeId = await Arrange();
        TheReaderSees(OnTag(Cola), OnPackage(Cola));
        await Verify(await Upload(storeId, Cola));

        await new ProfileService(Configuration(), _photos).Delete();

        var row = (await Evidence())!;
        Assert.Equal(1, row.Matches);
        Assert.Empty(row.ContributorIds);
    }

    [Fact]
    public void AutoTrust_OneMatchIsEnough_ButNotNone()
    {
        var trust = new TagBarcodeSettings().AutoTrust;

        Assert.True(trust.IsMet(1, 0, 1));
        Assert.False(trust.IsMet(0, 0, 0));
        Assert.False(new TagBarcodeAutoTrust { MinMatches = 0 }.IsMet(0, 0, 1));
    }

    [Fact]
    public async Task Verify_OneMatchTrustsTheChain_WithTheDefaults()
    {
        _tags = new TagBarcodeSettings();
        var storeId = await Arrange();
        TheReaderSees(OnTag(Cola), OnPackage(Cola));

        Assert.True((await Verify(await Upload(storeId, Cola))).TagBarcodeIsProductCode);
    }
}
