using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Kroger.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Kroger.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

/// <summary>UPCs from the numbers on Kroger's tags.</summary>
public class KrogerTests : TestBase
{
    private const string Id = "0001111008998";
    private const string Gtin14 = "00011110089984";

    private static readonly KrogerSettings s_settings = new() { Banners = ["Kroger", "Fred Meyer"] };

    private readonly FakeLabelExtractor _extractor = new();
    private readonly MemoryPhotoStorage _photos = new();
    private readonly FakeKroger _kroger = new();

    private sealed class FakeKroger : IKrogerProducts
    {
        public List<string> Sells { get; } = [];
        public int Calls { get; private set; }

        public Task<IReadOnlyList<string>> Existing(IReadOnlyCollection<string> productIds, CancellationToken cancellationToken = default)
        {
            Calls++;
            return Task.FromResult<IReadOnlyList<string>>([.. Sells.Where(productIds.Contains)]);
        }
    }

    [Theory]
    [InlineData("11110-08998")]
    [InlineData("0 11110 08998 4")]
    [InlineData("0001111008998")]
    public void Candidates_TakeTheNumberWithOrWithoutItsCheckDigit(string printed)
        => Assert.Equal(Gtin14, KrogerCodes.Candidates([printed]).Concat(KrogerCodes.WithCheckDigit([printed])).First(x => x.Key == Id).Value);

    /// <summary>From a real electronic tag (design/tags/kroger-mission-tag.jpg): 13 digits, no check digit. Kroger answered with this id on 2026-12-17.</summary>
    [Fact]
    public void Candidates_ARealTag()
        => Assert.Equal("00073731071090", KrogerCodes.Candidates(["050 30", "0007373107109"])["0007373107109"]);

    /// <summary>The numbers on the three real tags, with the UPCs Kroger's products have (2026-12-17).</summary>
    [Theory]
    [InlineData("0007373107109", "00073731071090")]
    [InlineData("01 0001600026460", "00016000264601")]
    [InlineData("8411490216", "00084114902160")]
    public void Candidates_TheFilterOnRealTags(string printed, string gtin)
        => Assert.Equal(gtin, Assert.Single(KrogerCodes.Candidates([printed])).Value);

    [Fact]
    public async Task Decide_ANumberNobodyKnows_IsOnlyOffered()
    {
        var capture = await Run();

        Assert.Equal((null, Gtin14), (capture.ProductGtin, capture.Extraction?.CandidateGtin));
    }

    private static byte[] SmallPhoto()
    {
        using var bitmap = new SkiaSharp.SKBitmap(640, 480);
        using var data = bitmap.Encode(SkiaSharp.SKEncodedImageFormat.Jpeg, 80);
        return data.ToArray();
    }

    private static DbEntity.CaptureExtraction Tag(string number)
        => new() { NameRaw = "Oats", Quantity = 1, Unit = UnitConstants.Piece, Price = 1.99m, CurrencyCode = "USD", CandidateUpcDigits = number };

    /// <summary>The whole photo gives a made-up number; the enlarged cut of the tag, a wider picture here, gives <paramref name="onTheCut"/>.</summary>
    private Task<DbEntity.Capture> RunSmallTag(string onTheCut)
    {
        _extractor.Boxes = [new TagBox(0.3, 0.3, 0.4, 0.3)];
        _extractor.Result = photo =>
        {
            using var image = SkiaSharp.SKBitmap.Decode(photo);
            return new LabelExtractionResult(LabelExtractionStatus.Succeeded, Tag(image.Width > 1000 ? onTheCut : "0001800025450"));
        };
        return Run(SmallPhoto(), read: false);
    }

    [Fact]
    public async Task Decide_ASmallTag_IsReadAgainEnlarged()
    {
        _kroger.Sells.Add(Id);

        var capture = await RunSmallTag(Id);

        Assert.Equal((Gtin14, Id), (capture.ProductGtin, capture.Extraction?.CandidateUpcDigits));
    }

    [Fact]
    public async Task Decide_TwoReadingsThatAgree_NeedNoKroger()
    {
        _extractor.Boxes = [new TagBox(0.3, 0.3, 0.4, 0.3)];
        _extractor.Read(Tag(Id));

        var capture = await Run(SmallPhoto(), read: false);

        Assert.Equal((CaptureStatusConstants.AwaitingVerification, Gtin14, 0), (capture.Status, capture.ProductGtin, _kroger.Calls));
    }

    [Fact]
    public async Task Decide_TwoReadingsThatDiffer_OfferNothing()
    {
        var capture = await RunSmallTag("0000000002450");

        Assert.Equal((null, null), (capture.ProductGtin, capture.Extraction?.CandidateGtin));
    }

    [Theory]
    [InlineData("000-43000-09171")]
    [InlineData("0287473 000-43000-09171")]
    [InlineData("0004300009171")]
    public void Publix_TheFilter(string printed)
        => Assert.Equal("00043000091715", Assert.Single(PublixCodes.Candidates([printed])).Value);

    [Fact]
    public void Publix_SkipsItemNumbersAndRunTogetherDigits()
        => Assert.Empty(PublixCodes.Candidates(["0287473", "02874730004300009171", "2-R-6", null]));

    [Fact]
    public async Task Decide_Publix_TwoReadingsThatAgree_GiveTheUpcWithoutKroger()
    {
        _extractor.Boxes = [new TagBox(0.3, 0.3, 0.4, 0.3)];
        _extractor.Read(Tag("000-43000-09171"));

        var capture = await Run(SmallPhoto(), read: false, chain: "Publix");

        Assert.Equal(("00043000091715", CaptureStatusConstants.AwaitingVerification, 0), (capture.ProductGtin, capture.Status, _kroger.Calls));
    }

    /// <summary>Two real Walmart tags (2026-12-18); the package barcodes read 0 39400 01723 3 and 0 41500 22022 2.</summary>
    [Theory]
    [InlineData("03940001723", "00039400017233")]
    [InlineData("04150022022", "00041500220222")]
    [InlineData("3940001723", "00039400017233")]
    [InlineData("039400017233", "00039400017233")]
    [InlineData("0039400017233", "00039400017233")]
    public void Walmart_TheFilterOnRealTags(string printed, string gtin)
        => Assert.Equal(gtin, Assert.Single(WalmartCodes.Candidates([printed])).Value);

    [Fact]
    public void Walmart_SkipsStoreCodesAndNumbersThatCannotBeUpcs()
    {
        // The tag's own barcode and the department beside it, the case size, a 12 digit number with a wrong check digit, and a shop's own range.
        Assert.Empty(WalmartCodes.Candidates(["00851000", "MDI 00851000", "PK 12 OZ", "039400017234", "2000000000008", null]));
    }

    [Theory]
    [InlineData("Walmart", "US", true)]
    [InlineData("Walmart Neighborhood Market", "US", true)]
    [InlineData("Wal-Mart", "US", true)]
    [InlineData("Walmart", "CA", false)]
    [InlineData("Walmarton", "US", false)]
    public void Walmart_Covers(string chain, string country, bool covered)
        => Assert.Equal(covered, WalmartCodes.Covers(chain, "Store", country));

    [Fact]
    public async Task Decide_Walmart_TwoReadingsThatAgree_GiveTheUpc()
    {
        _extractor.Boxes = [new TagBox(0.3, 0.3, 0.4, 0.3)];
        _extractor.Read(Tag("03940001723"));

        var capture = await Run(SmallPhoto(), read: false, chain: "Walmart");

        Assert.Equal(("00039400017233", CaptureStatusConstants.AwaitingVerification, 0), (capture.ProductGtin, capture.Status, _kroger.Calls));
    }

    [Fact]
    public void Candidates_SkipShortNumbersAndText()
        => Assert.Empty(KrogerCodes.Candidates(["4840", "CAP 13", null]));

    [Theory]
    [InlineData("Kroger", "US", true)]
    [InlineData("Fred Meyer", "US", true)]
    [InlineData("Krogerton", "US", false)]
    [InlineData("Kroger", "EE", false)]
    public void Covers(string chain, string country, bool covered)
        => Assert.Equal(covered, s_settings.Covers(chain, "Store", country));

    private CaptureProcessorService Processor()
        => new(Configuration(), _extractor, _photos, new CaptureSettings { AutoAccept = true }, krogerSettings: s_settings, kroger: _kroger);

    private async Task<DbEntity.Capture> Run(byte[]? photo = null, bool read = true, string chain = "Kroger")
    {
        User.UserId = await AddContributor();
        var storeId = await AddStore(chain: chain, countryCode: "US");
        var context = NewContext();
        var capture = new DbEntity.Capture
        {
            ContributorId = User.UserId,
            ClientCaptureId = Guid.NewGuid(),
            StoreId = storeId,
            ObservedAt = Dates.CurrentDate,
            Status = CaptureStatusConstants.Pending,
        };
        capture.PhotoPath = await _photos.Save(capture.Id, Dates.CurrentDate, photo ?? TestPhoto.Jpeg());
        context.Capture.Add(capture);
        await context.SaveChangesAsync();
        if (read) _extractor.Read(new DbEntity.CaptureExtraction { NameRaw = "Teriyaki", Quantity = 1, Unit = UnitConstants.Piece, Price = 1.99m, CurrencyCode = "USD", ShelfCodes = ["11110-08998"] });

        await Processor().Process(capture.Id);
        return await NewContext().Capture.FirstAsync(x => x.Id == capture.Id);
    }

    [Fact]
    public async Task Decide_WhatKrogerSells_IsHeldForThePerson()
    {
        _kroger.Sells.Add(Id);

        var capture = await Run();

        Assert.Equal((CaptureStatusConstants.AwaitingVerification, Gtin14), (capture.Status, capture.ProductGtin));
    }

    [Fact]
    public async Task Decide_WhatKrogerDoesNotSell_NeedsReview()
        => Assert.Equal(CaptureStatusConstants.NeedsReview, (await Run()).Status);

    [Fact]
    public async Task Decide_Verified_KeepsTheProductWithoutAskingAgain()
    {
        _kroger.Sells.Add(Id);
        var capture = await Run();
        _kroger.Sells.Clear();
        capture.ProcessedAt = Dates.CurrentDate;

        await Processor().Decide(capture, new DbEntity.CaptureExtraction { NameRaw = "Teriyaki", Quantity = 1, Unit = UnitConstants.Piece, Price = 1.99m, CurrencyCode = "USD", ShelfCodes = ["11110-08998"] });

        Assert.Equal((Gtin14, 1), (capture.ProductGtin, _kroger.Calls));
    }

    [Fact]
    public async Task Decide_AnotherChain_AsksNothing()
    {
        await Run(chain: "Aldi");

        Assert.Equal(0, _kroger.Calls);
    }
}
