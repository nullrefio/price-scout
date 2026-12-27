using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class CaptureProcessorServiceTests : TestBase
{
    private const string Barcode = "4740489001544";

    private readonly FakeLabelExtractor _extractor = new();
    private readonly MemoryPhotoStorage _photos = new();

    private async Task<Guid> Upload(Guid storeId, Action<CaptureCreateModel> fill, bool withPhoto = false)
    {
        var model = new CaptureCreateModel
        {
            ClientCaptureId = Guid.NewGuid(),
            StoreId = storeId,
            ObservedAt = new LocalDateTime(2026, 12, 14, 11, 5),
            UtcOffsetMinutes = 120,
        };
        fill(model);
        var sut = new CaptureService(Configuration(), _photos);
        return (await sut.Create(model, withPhoto ? TestPhoto.Jpeg() : [])).CaptureId;
    }

    private Task Run(Guid captureId) => new CaptureProcessorService(Configuration(), _extractor, _photos, new CaptureSettings { AutoAccept = true }).Process(captureId);

    private Task<CaptureModel> Read(Guid captureId) => new CaptureService(Configuration(), _photos).Get(captureId);

    private async Task<Guid> Arrange()
    {
        User.UserId = await AddContributor();
        return await AddStore();
    }

    /// <summary>The processor as it is by default: a clean read waits for Verify.</summary>
    private Task RunHolding(Guid captureId) => new CaptureProcessorService(Configuration(), _extractor, _photos).Process(captureId);

    private static DbEntity.CaptureExtraction BathMat() => new()
    {
        NameRaw = "PC GRAY BATH MAT",
        Price = 11.86m,
        CurrencyCode = "EUR",
        RawSize = "ONESZ",
        Chain = "Walmart",
        CandidateUpcDigits = "68113115039",
    };

    [Fact]
    public async Task Process_ACandidateNobodyKnows_StaysACandidate()
    {
        _extractor.Read(BathMat());
        var id = await Upload(await Arrange(), _ => { }, withPhoto: true);

        await Run(id);

        var capture = await Read(id);
        Assert.Equal(CaptureStatusConstants.NeedsReview, capture.Status);
        Assert.Null(capture.ProductGtin);
        Assert.Equal("681131150392", capture.Tag!.CandidateGtin);
        Assert.Equal(0, await NewContext().Product.CountAsync());
    }

    [Fact]
    public async Task Process_ACandidateTheCatalogHas_IsTheProduct_AndAScanBeatsIt()
    {
        var storeId = await Arrange();
        await Run(await Upload(storeId, x =>
        {
            Typed(x);
            x.ScannedBarcode = null;
            x.ProductBarcode = "681131150392";
        }));
        _extractor.Read(BathMat());

        var known = await Upload(storeId, _ => { }, withPhoto: true);
        await Run(known);
        var scanned = await Upload(storeId, x => x.ProductBarcode = Barcode, withPhoto: true);
        await Run(scanned);

        Assert.Equal("00681131150392", (await Read(known)).ProductGtin);
        Assert.Equal("0" + Barcode, (await Read(scanned)).ProductGtin);
    }

    [Fact]
    public async Task Process_AShopsOwnNumberWithAGoodCheckDigit_MakesNoProduct()
    {
        var id = await Upload(await Arrange(), x =>
        {
            Typed(x);
            x.ScannedBarcode = "2012345678903";
        });

        await Run(id);

        var capture = await Read(id);
        Assert.Equal(CaptureStatusConstants.NeedsReview, capture.Status);
        Assert.Null(capture.ProductGtin);
        Assert.Equal("2012345678903", capture.ScannedBarcode);
        Assert.Equal(0, await NewContext().Product.CountAsync());
    }

    [Fact]
    public async Task Process_CleanCapture_WaitsForVerify_AndRecordsNothing()
    {
        var id = await Upload(await Arrange(), Typed);

        await RunHolding(id);

        var capture = await Read(id);
        Assert.Equal(CaptureStatusConstants.AwaitingVerification, capture.Status);
        Assert.Empty(capture.ReviewReasons);
        Assert.Equal("Eggs", capture.Name);
        await using var context = NewContext();
        Assert.False(await context.PriceObservation.AnyAsync());
        Assert.False(await context.Product.AnyAsync());
        Assert.DoesNotContain(id, await new CaptureProcessorService(Configuration(), _extractor, _photos).GetDue());
    }

    [Fact]
    public async Task Process_AfterVerify_AcceptsAndRecords()
    {
        var id = await Upload(await Arrange(), Typed);
        await RunHolding(id);
        var model = new CaptureUpdateModel { ScannedBarcode = Barcode, Price = 2.60m, CurrencyCode = "EUR", Name = "Eggs", Quantity = 6, Unit = UnitConstants.Piece };

        await new CaptureService(Configuration(), _photos).Update(id, model);
        await RunHolding(id);

        Assert.Equal(CaptureStatusConstants.Accepted, (await Read(id)).Status);
        await using var context = NewContext();
        Assert.Equal(1, await context.PriceObservation.CountAsync());
    }

    [Theory]
    [InlineData("Eggs", "Eggs", true)]
    [InlineData("Hen eggs", "Hen eggs", false)]
    public async Task Process_EnglishName_IsMachineUnlessTheContributorChangedIt(string sentBack, string expected, bool machine)
    {
        _extractor.Result = _ => new LabelExtractionResult(LabelExtractionStatus.Succeeded, new DbEntity.CaptureExtraction { NameRaw = "Munad", NameEn = "Eggs", NameLanguage = "ET" });
        var id = await Upload(await Arrange(), x => { Typed(x); x.Name = "Munad"; x.NameEn = sentBack; }, withPhoto: true);

        await Run(id);

        await using var context = NewContext();
        var product = await context.Product.SingleAsync();
        Assert.Equal((expected, machine, "et"), (product.NameEn, product.NameEnIsMachine, product.NameLanguage));
    }

    [Fact]
    public async Task Process_LaterTranslation_DoesNotReplaceACorrectedName()
    {
        var storeId = await Arrange();
        await Run(await Upload(storeId, x => { Typed(x); x.NameEn = "Hen eggs"; }));
        _extractor.Result = _ => new LabelExtractionResult(LabelExtractionStatus.Succeeded, new DbEntity.CaptureExtraction { NameRaw = "Eggs", NameEn = "Chicken egg", NameLanguage = "et" });

        // Sent back untouched, as Verify sends what it was shown.
        await Run(await Upload(storeId, x => { Typed(x); x.NameEn = "Chicken egg"; }, withPhoto: true));

        await using var context = NewContext();
        var product = await context.Product.SingleAsync();
        Assert.Equal(("Hen eggs", false), (product.NameEn, product.NameEnIsMachine));
    }

    private static DbEntity.CaptureExtraction Eggs() => Samples.All().Single(x => x.Extraction.Gtin == Barcode).Extraction;

    private static void Typed(CaptureCreateModel model)
    {
        model.ScannedBarcode = Barcode;
        model.Price = 2.60m;
        model.CurrencyCode = "eur";
        model.Name = "Eggs";
        model.Quantity = 6;
        model.Unit = UnitConstants.Piece;
    }

    [Fact]
    public async Task PurgeOldPhotos_DeletesOnlyOldPhotos_AndSendsAWaitingCaptureToReview()
    {
        var storeId = await Arrange();
        var old = await Upload(storeId, _ => { }, withPhoto: true);
        var recent = await Upload(storeId, _ => { }, withPhoto: true);
        _photos.Written[$"{old:N}.jpg"] = DateTime.UtcNow.AddHours(-2);
        _photos.Written[$"{recent:N}.jpg"] = DateTime.UtcNow.AddMinutes(-5);
        var capture = (await Read(old)).CaptureId;

        var purged = await new CaptureProcessorService(Configuration(), _extractor, _photos, new CaptureSettings { AutoAccept = true }).PurgeOldPhotos();

        Assert.Equal(1, purged);
        Assert.DoesNotContain($"{old:N}.jpg", _photos.Files.Keys);
        Assert.Contains($"{recent:N}.jpg", _photos.Files.Keys);
        var model = await Read(capture);
        Assert.Equal(CaptureStatusConstants.NeedsReview, model.Status);
        Assert.Contains(CaptureProcessorService.PhotoPurgedReason, model.ReviewReasons);
        Assert.Equal(CaptureStatusConstants.Pending, (await Read(recent)).Status);
    }

    [Fact]
    public async Task Process_EverySamplePhoto_AcceptsWithTheValuesOnTheLabel()
    {
        var storeId = await Arrange();

        foreach (var (file, extraction) in Samples.All())
        {
            _extractor.Read(extraction);
            // The mustard's tag shows the shop's own number, so the product's barcode has to come from the package.
            var isShopCode = !Gtin.IsProductCode(extraction.Gtin);
            var id = await Upload(storeId, x => x.ProductBarcode = isShopCode ? "8715700017006" : null, withPhoto: true);

            await Run(id);

            var capture = await Read(id);
            Assert.True(capture.Status == CaptureStatusConstants.Accepted, $"{file}: {string.Join(" ", capture.ReviewReasons)}");
            Assert.Equal(extraction.Price, capture.Price);
            Assert.NotNull(capture.ProductId);
        }

        var context = NewContext();
        Assert.Equal(3, await context.Product.CountAsync());
        Assert.Equal(3, await context.PriceObservation.CountAsync());
        Assert.Contains(await context.Product.ToListAsync(), x => x.Gtin == "08715700017006");
        Assert.DoesNotContain(await context.Product.ToListAsync(), x => x.Gtin == "00000050457403");
        Assert.All(await context.Capture.ToListAsync(), x => Assert.True(Gtin.IsProductCode(x.ProductGtin)));
    }

    [Fact]
    public async Task Process_SecondCaptureOfAKnownProduct_NeedsOnlyBarcodePriceAndCurrency()
    {
        var storeId = await Arrange();
        await Run(await Upload(storeId, Typed));
        var id = await Upload(storeId, x => { x.ScannedBarcode = Barcode; x.Price = 2.80m; x.CurrencyCode = "EUR"; });

        await Run(id);

        var capture = await Read(id);
        Assert.Equal(CaptureStatusConstants.Accepted, capture.Status);
        Assert.Equal("Eggs", capture.Name);
        Assert.Equal(6, capture.Quantity);
        Assert.Equal(PriceTypeConstants.Regular, capture.PriceType);
        Assert.Equal(1, await NewContext().Product.CountAsync());
        Assert.Equal(0, _extractor.Calls);
    }

    [Fact]
    public async Task Process_PhotoOnlyWithNoKey_NeedsReviewAndSaysWhy()
    {
        var id = await Upload(await Arrange(), _ => { }, withPhoto: true);

        await Run(id);

        var capture = await Read(id);
        Assert.Equal(CaptureStatusConstants.NeedsReview, capture.Status);
        Assert.Contains(capture.ReviewReasons, x => x.Contains("not set up"));
        // A capture in review keeps its photo for the admin dashboard, and the reasons the phone shows are kept beside it.
        Assert.Contains($"{id:N}.jpg", _photos.Files.Keys);
        Assert.Equal(capture.ReviewReasons, await ErrorReasons(id));
    }

    private async Task<List<string>> ErrorReasons(Guid id)
        => (await NewContext().Capture.AsNoTracking().SingleAsync(x => x.Id == id)).ErrorReasons;

    [Fact]
    public async Task Process_PhotoOnlyWithNoKey_WithKeepingOff_DeletesThePhoto()
    {
        var id = await Upload(await Arrange(), _ => { }, withPhoto: true);

        await new CaptureProcessorService(Configuration(), _extractor, _photos, new CaptureSettings { AutoAccept = true, FailedPhotoDays = 0 }).Process(id);

        Assert.Equal(CaptureStatusConstants.NeedsReview, (await Read(id)).Status);
        Assert.Empty(_photos.Files);
    }

    [Fact]
    public async Task Process_ACleanReading_DeletesThePhotoAndKeepsNoReasons()
    {
        _extractor.Read(Eggs());
        var id = await Upload(await Arrange(), _ => { }, withPhoto: true);

        await Run(id);

        Assert.Empty(_photos.Files);
        Assert.Empty(await ErrorReasons(id));
    }

    [Fact]
    public async Task PurgeOldPhotos_SparesTheKeptPhotoOfAFailedCapture_UntilItExpires()
    {
        var id = await Upload(await Arrange(), _ => { }, withPhoto: true);
        await Run(id);
        _photos.Written[$"{id:N}.jpg"] = DateTime.UtcNow.AddDays(-3);
        var sut = new CaptureProcessorService(Configuration(), _extractor, _photos, new CaptureSettings { AutoAccept = true, FailedPhotoDays = 30 });

        Assert.Equal(0, await sut.PurgeOldPhotos());
        Assert.Contains($"{id:N}.jpg", _photos.Files.Keys);

        // 31 days on, the photo and its path go, and the reasons stay.
        var context = NewContext();
        var capture = await context.Capture.SingleAsync(x => x.Id == id);
        capture.ProcessedAt = Dates.CurrentDate.AddDays(-31);
        await context.SaveChangesAsync();

        Assert.Equal(1, await sut.PurgeOldPhotos());
        Assert.Empty(_photos.Files);
        var after = await NewContext().Capture.AsNoTracking().SingleAsync(x => x.Id == id);
        Assert.Null(after.PhotoPath);
        Assert.NotEmpty(after.ErrorReasons);
    }

    [Fact]
    public async Task Process_TypedPriceDiffersFromLabel_NeedsReviewAndACorrectionAccepts()
    {
        var storeId = await Arrange();
        _extractor.Read(Eggs());
        var id = await Upload(storeId, x => x.Price = 2.90m, withPhoto: true);
        await Run(id);
        Assert.Contains((await Read(id)).ReviewReasons, x => x.Contains("differs from the price on the label"));

        var service = new CaptureService(Configuration(), _photos);
        var updated = await service.Update(id, new CaptureUpdateModel { Price = 2.90m, UnitPriceLabel = 0.48m });
        Assert.Equal(CaptureStatusConstants.Pending, updated.Status);
        await Run(id);

        var capture = await Read(id);
        Assert.True(capture.Status == CaptureStatusConstants.Accepted, string.Join(" ", capture.ReviewReasons));
        Assert.Equal(2.90m, capture.Price);
        Assert.Equal(1, _extractor.Calls);
        Assert.Empty(_photos.Files);
    }

    [Fact]
    public async Task Process_PriceFarFromTheUsualOne_IsQuestionedUntilSentAgain()
    {
        var storeId = await Arrange();
        for (var i = 0; i < PriceStatistics.OutlierMinimumPrices; i++)
        {
            await Run(await Upload(storeId, Typed));
        }

        var id = await Upload(storeId, x => { Typed(x); x.Price *= 10; x.UnitPriceLabel = null; });
        await Run(id);
        var questioned = await Read(id);
        Assert.Equal(CaptureStatusConstants.NeedsReview, questioned.Status);
        Assert.Contains(questioned.ReviewReasons, x => x.Contains("far from the usual price"));

        var confirmed = new CaptureUpdateModel { ScannedBarcode = Barcode, Price = 26.00m, CurrencyCode = "EUR", Name = "Eggs", Quantity = 6, Unit = UnitConstants.Piece };
        await new CaptureService(Configuration(), _photos).Update(id, confirmed);
        await Run(id);
        Assert.Equal(CaptureStatusConstants.Accepted, (await Read(id)).Status);
    }

    [Fact]
    public async Task Process_PriceDoesNotMatchUnitPrice_NeedsReview()
    {
        var storeId = await Arrange();
        var extraction = Eggs();
        extraction.UnitPriceLabel = 0.53m;
        _extractor.Read(extraction);
        var id = await Upload(storeId, _ => { }, withPhoto: true);

        await Run(id);

        Assert.Contains((await Read(id)).ReviewReasons, x => x.Contains("but the label says 0.53"));
    }

    [Fact]
    public async Task Process_VerifyingAUnitPriceDiscrepancy_AcceptsIt()
    {
        var storeId = await Arrange();
        var extraction = Eggs();
        extraction.UnitPriceLabel = 0.53m;
        _extractor.Read(extraction);
        var id = await Upload(storeId, _ => { }, withPhoto: true);
        await Run(id);
        var held = await Read(id);
        Assert.Contains(held.ReviewReasons, x => x.Contains("but the label says 0.53"));

        // Verify sends back what was shown, unchanged.
        var verified = new CaptureUpdateModel { ScannedBarcode = held.ScannedBarcode, Price = held.Price, CurrencyCode = held.CurrencyCode, Name = held.Name, Quantity = held.Quantity, Unit = held.Unit, UnitPriceLabel = 0.53m };
        await new CaptureService(Configuration(), _photos).Update(id, verified);
        await Run(id);

        var after = await Read(id);
        Assert.Equal(CaptureStatusConstants.Accepted, after.Status);
    }

    [Fact]
    public async Task Process_WrongScannedBarcode_DoesNotFallBackToTheLabels()
    {
        var storeId = await Arrange();
        _extractor.Read(Eggs());
        var id = await Upload(storeId, x => x.ScannedBarcode = "4740489001545", withPhoto: true);

        await Run(id);

        Assert.Contains((await Read(id)).ReviewReasons, x => x.Contains("not a valid product barcode"));
    }

    [Theory]
    [InlineData("XXQ", "not a known currency code")]
    [InlineData("usd", "The currency is USD, but prices in this store are in EUR.")]
    public async Task Process_BadCurrency_NeedsReview(string? currency, string reason)
    {
        var id = await Upload(await Arrange(), x => { Typed(x); x.CurrencyCode = currency; });

        await Run(id);

        Assert.Contains((await Read(id)).ReviewReasons, x => x.Contains(reason));
    }

    [Fact]
    public async Task Process_NoCurrency_TakesTheStoreCountrys()
    {
        var id = await Upload(await Arrange(), x => { Typed(x); x.CurrencyCode = null; });

        await Run(id);

        var capture = await Read(id);
        Assert.Equal((CaptureStatusConstants.Accepted, "EUR"), (capture.Status, capture.CurrencyCode));
    }

    [Fact]
    public async Task Process_TagInAnotherCurrency_IsFlaggedEvenWhenTheTypedOneIsLocal()
    {
        var storeId = await Arrange();
        var extraction = Eggs();
        extraction.CurrencyCode = "USD";
        _extractor.Read(extraction);
        var id = await Upload(storeId, x => x.CurrencyCode = "EUR", withPhoto: true);

        await Run(id);

        var capture = await Read(id);
        Assert.Equal(CaptureStatusConstants.NeedsReview, capture.Status);
        Assert.Contains("The currency is USD, but prices in this store are in EUR.", capture.ReviewReasons);
    }

    [Fact]
    public async Task Process_OverlongExtraction_IsCutToTheColumns()
    {
        var storeId = await Arrange();
        var extraction = Eggs();
        extraction.NameRaw = new string('a', 500);
        extraction.CurrencyCode = "EURO";
        _extractor.Read(extraction);
        var id = await Upload(storeId, x => x.CurrencyCode = "EUR", withPhoto: true);

        await Run(id);

        var capture = await Read(id);
        Assert.Equal(CaptureStatusConstants.Accepted, capture.Status);
        Assert.Equal(DbEntity.CaptureExtraction.MaxLengthValues.NameRaw, capture.Name!.Length);
    }

    [Fact]
    public async Task Process_TransientFailures_StopAtTheCapAndNeedReview()
    {
        _extractor.Result = _ => new LabelExtractionResult(LabelExtractionStatus.Failed, IsTransient: true);
        var id = await Upload(await Arrange(), _ => { }, withPhoto: true);

        for (var i = 0; i < CaptureProcessorService.MaxAttempts + 2; i++)
        {
            await Run(id);
        }

        Assert.Equal(CaptureProcessorService.MaxAttempts, _extractor.Calls);
        Assert.Equal(CaptureStatusConstants.NeedsReview, (await Read(id)).Status);
    }

    [Fact]
    public async Task Process_ExtractorThatThrows_IsGivenUpAfterTheCap()
    {
        _extractor.Result = _ => throw new InvalidOperationException("boom");
        var id = await Upload(await Arrange(), _ => { }, withPhoto: true);
        for (var i = 0; i < CaptureProcessorService.MaxAttempts; i++)
        {
            await Assert.ThrowsAsync<InvalidOperationException>(() => Run(id));
        }

        await Run(id);

        var capture = await Read(id);
        Assert.Equal(CaptureStatusConstants.NeedsReview, capture.Status);
        Assert.Contains(capture.ReviewReasons, x => x.Contains("could not be processed"));
    }

    [Fact]
    public async Task GetDue_AfterAFailedAttempt_WaitsBeforeTheNext()
    {
        _extractor.Result = _ => new LabelExtractionResult(LabelExtractionStatus.Failed, IsTransient: true);
        var id = await Upload(await Arrange(), _ => { }, withPhoto: true);
        var sut = new CaptureProcessorService(Configuration(), _extractor, _photos, new CaptureSettings { AutoAccept = true });
        Assert.Contains(id, await sut.GetDue());

        await Run(id);

        // Still needed for the next attempt.
        Assert.Single(_photos.Files);
        Dates.CurrentDate = DateTime.UtcNow;
        Assert.DoesNotContain(id, await sut.GetDue());
        Dates.CurrentDate = DateTime.UtcNow + CaptureProcessorService.RetryDelay + TimeSpan.FromSeconds(1);
        Assert.Contains(id, await sut.GetDue());
    }

    private static byte[] ShelfPhoto()
    {
        using var bitmap = new SkiaSharp.SKBitmap(1000, 400);
        bitmap.Erase(SkiaSharp.SKColors.White);
        using var image = SkiaSharp.SKImage.FromBitmap(bitmap);
        return image.Encode(SkiaSharp.SKEncodedImageFormat.Jpeg, 80).ToArray();
    }

    private async Task<Guid> UploadShelf(Guid storeId, int tags, bool autoVerify = false)
    {
        _extractor.Boxes = [.. Enumerable.Range(0, tags).Select(i => new TagBox(i * 0.2, 0.4, 0.15, 0.2))];
        var read = 0;
        _extractor.Result = _ =>
        {
            var i = read++ % Math.Max(1, tags);
            string[] codes = ["4744317010166", "4744317010142", "4744317012115", "4744317012146", "8002270626883"];
            return new LabelExtractionResult(LabelExtractionStatus.Succeeded, new()
            {
                NameRaw = "JOOK " + i, Quantity = 250, Unit = UnitConstants.Millilitre, Price = 1.59m, CurrencyCode = "EUR",
                PrintedBarcodes = [new() { Value = codes[i], Place = "shelfTag" }],
            });
        };
        var model = new CaptureCreateModel { ClientCaptureId = Guid.NewGuid(), StoreId = storeId, ObservedAt = new LocalDateTime(2026, 12, 14, 11, 5), UtcOffsetMinutes = 120, ScannedBarcode = "4744317012115", AutoVerify = autoVerify };
        return (await new CaptureService(Configuration(), _photos).Create(model, ShelfPhoto())).CaptureId;
    }

    [Theory]
    // Inside the second tag's box it is that tag's; above the tags it is a package's.
    [InlineData(190, null)]
    [InlineData(40, "8002270626883")]
    public async Task Process_TagsFoundButNotRead_KeepOnlyACodeOffTheTags(int top, string? expected)
    {
        var id = await UploadShelf(await Arrange(), 2);
        var context = NewContext();
        var capture = await context.Capture.SingleAsync(x => x.Id == id);
        capture.ProductBarcode = "8002270626883";
        // The photo is 1000 by 400, the second box 200..350 by 160..240.
        capture.DetectedBarcodes = [new() { Value = "8002270626883", Left = 220, Top = top, Width = 100, Height = 20 }];
        await context.SaveChangesAsync();
        _extractor.Result = _ => new LabelExtractionResult(LabelExtractionStatus.Succeeded, new() { NameRaw = "JOOK", Price = null, PrintedBarcodes = [] });

        await RunHolding(id);

        Assert.Equal(expected, (await Read(id)).ProductBarcode);
    }

    [Fact]
    public async Task Process_APhotoOfFiveTags_MakesFiveCapturesToVerify()
    {
        var id = await UploadShelf(await Arrange(), 5);

        await RunHolding(id);

        var first = await Read(id);
        var all = await NewContext().Capture.OrderBy(x => x.Extraction!.NameRaw).ToListAsync();
        Assert.Equal(5, all.Count);
        Assert.All(all, x => Assert.Equal(CaptureStatusConstants.AwaitingVerification, x.Status));
        // Each has the code on its own tag, not the one the phone happened to see.
        Assert.Equal("4744317010166", first.ScannedBarcode);
        Assert.Equal(5, all.Select(x => x.ScannedBarcode).Distinct().Count());
        Assert.All(all.Where(x => x.Id != id), x => Assert.Equal(first.ClientCaptureId, x.Extraction!.PhotoOf));
        Assert.Null(first.PhotoClientCaptureId);
        // Every tag, the first too, says where it lies in the photo so that the phone can show it alone.
        Assert.All(all, x => Assert.Equal(0.4, x.Extraction!.PhotoBox!.Y));
        Assert.Equal(new[] { 0.0, 0.2, 0.4, 0.6, 0.8 }, all.Select(x => x.Extraction!.PhotoBox!.X).Order().Select(x => Math.Round(x, 1)));
    }

    [Fact]
    public async Task Process_EveryTagOfAPhoto_KeepsItsAutoVerifyChoice()
    {
        var id = await UploadShelf(await Arrange(), 3, autoVerify: true);

        await RunHolding(id);

        var all = await NewContext().Capture.ToListAsync();
        Assert.Equal(3, all.Count);
        Assert.All(all, x => Assert.True(x.AutoVerify));
    }

    [Fact]
    public async Task Process_APhotoOfOneTag_IsReadWhole()
    {
        var id = await UploadShelf(await Arrange(), 1);

        await RunHolding(id);

        Assert.Equal((1, 1), (_extractor.Calls, await NewContext().Capture.CountAsync()));
        Assert.Equal("4744317012115", (await Read(id)).ScannedBarcode);
    }
}
