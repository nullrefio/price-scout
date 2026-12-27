using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class ShelfCodesTests
{
    [Fact]
    public void ScopeKey_StoreWithAChain_IsTheChainInItsCountryInUpperCase()
        => Assert.Equal("chain:EE:PRISMA", ShelfCodes.ScopeKey(Guid.NewGuid(), "ee", " Prisma "));

    [Theory]
    [InlineData(null)]
    [InlineData("")]
    [InlineData("   ")]
    public void ScopeKey_StoreWithoutAChain_IsTheStore(string? chain)
    {
        var storeId = Guid.Parse("6f9619ff-8b86-4d01-b42d-00c04fc964ff");

        Assert.Equal("store:6f9619ff-8b86-4d01-b42d-00c04fc964ff", ShelfCodes.ScopeKey(storeId, "EE", chain));
    }

    [Theory]
    [InlineData("0000050457403", "00000050457403")]
    [InlineData("50457403", "00000050457403")]
    [InlineData(" 555012 ", "555012")]
    [InlineData("4740489001545", "4740489001545")]
    public void Normalize_ValidGtinBecomes14DigitsAndAnythingElseStaysAsScanned(string code, string expected)
        => Assert.Equal(expected, ShelfCodes.Normalize(code));
}

public class CatalogCursorTests
{
    [Fact]
    public void Encode_ThenDecode_GivesTheSamePosition()
    {
        var cursor = new CatalogCursor(new DateTime(2026, 12, 14, 12, 0, 0, DateTimeKind.Utc).AddTicks(1234567), Guid.NewGuid());

        Assert.True(CatalogCursor.TryDecode(cursor.Encode(), out var decoded));
        Assert.Equal(cursor, decoded);
        Assert.Equal(DateTimeKind.Utc, decoded.ModifiedTimestamp.Kind);
    }

    [Theory]
    [InlineData("")]
    [InlineData("not a cursor")]
    [InlineData("AAAA")]
    [InlineData("_____________________________________w")]
    public void TryDecode_Garbage_IsFalse(string value)
        => Assert.False(CatalogCursor.TryDecode(value, out _));
}

public class ShelfCodeProcessingTests : TestBase
{
    private const string Eggs = "4740489001544";
    private const string Pens = "4006381333931";
    private const string Coffee = "5901234123457";
    private const string Internal = "555012";

    private readonly FakeLabelExtractor _extractor = new();
    private readonly MemoryPhotoStorage _photos = new();

    private async Task<Guid> Upload(Guid storeId, string? shelfCode, string? productBarcode, bool newProduct = true)
    {
        var model = new CaptureCreateModel
        {
            ClientCaptureId = Guid.NewGuid(),
            StoreId = storeId,
            ObservedAt = new LocalDateTime(2026, 12, 14, 11, 5),
            UtcOffsetMinutes = 120,
            ScannedBarcode = shelfCode,
            ProductBarcode = productBarcode,
            Price = 2.60m,
            CurrencyCode = "EUR",
        };
        if (newProduct)
        {
            model.Name = "Product";
            model.Quantity = 6;
            model.Unit = UnitConstants.Piece;
        }

        return (await new CaptureService(Configuration(), _photos).Create(model, [])).CaptureId;
    }

    private async Task<CaptureModel> Run(Guid captureId)
    {
        await new CaptureProcessorService(Configuration(), _extractor, _photos, new CaptureSettings { AutoAccept = true }).Process(captureId);
        return await new CaptureService(Configuration(), _photos).Get(captureId);
    }

    private async Task<CaptureModel> Capture(Guid storeId, string? shelfCode, string? productBarcode, bool newProduct = true)
        => await Run(await Upload(storeId, shelfCode, productBarcode, newProduct));

    private static void Accepted(CaptureModel capture) => Assert.True(capture.Status == CaptureStatusConstants.Accepted, string.Join(" ", capture.ReviewReasons));

    private async Task<Guid> Arrange(string? chain = "Prisma", string name = "TEST Prisma Kristiine")
    {
        User.UserId = await AddContributor();
        return await AddStore(chain: chain, name: name);
    }

    [Fact]
    public async Task Process_InvalidProductBarcode_NeedsReview()
    {
        var capture = await Capture(await Arrange(), Internal, "4740489001545");

        Assert.Equal(CaptureStatusConstants.NeedsReview, capture.Status);
        Assert.Contains(ProductIdentity.InvalidProductBarcode("4740489001545"), capture.ReviewReasons);
        Assert.Empty(await NewContext().ShelfCode.ToListAsync());
    }

    [Fact]
    public async Task Process_ShelfCodeAndNewProductBarcode_CreatesTheProductAndLinksTheCodeInTheSameSave()
    {
        var capture = await Capture(await Arrange(), Internal, Eggs);

        Accepted(capture);
        var context = NewContext();
        var product = Assert.Single(await context.Product.ToListAsync());
        Assert.Equal("04740489001544", product.Gtin);
        var link = Assert.Single(await context.ShelfCode.ToListAsync());
        Assert.Equal((Internal, "chain:EE:PRISMA", product.Id, "EE", "PRISMA", (Guid?)null, 1), (link.Code, link.ScopeKey, link.ProductId, link.CountryCode, link.Chain, link.StoreId, link.ConfirmationCount));
        Assert.Equal(product.Id, capture.ProductId);
        Assert.Equal(Eggs, capture.ProductBarcode);
        Assert.Equal(Internal, capture.ScannedBarcode);
    }

    [Fact]
    public async Task Process_SameLinkAtAnotherStoreOfTheChain_IncrementsTheConfirmationCount()
    {
        var storeId = await Arrange();
        var otherStoreId = await AddStore(chain: "PRISMA", name: "TEST Prisma Mustamäe", latitude: 59.41);
        Accepted(await Capture(storeId, Internal, Eggs));

        Accepted(await Capture(otherStoreId, Internal, Eggs, newProduct: false));

        var link = Assert.Single(await NewContext().ShelfCode.ToListAsync());
        Assert.Equal(2, link.ConfirmationCount);
    }

    [Fact]
    public async Task Process_ShelfCodeAloneLinkedInTheChain_IsTheLinkedProductWithNoPhoto()
    {
        var storeId = await Arrange();
        var otherStoreId = await AddStore(chain: "Prisma", name: "TEST Prisma Mustamäe", latitude: 59.41);
        var first = await Capture(storeId, Internal, Eggs);

        var capture = await Capture(otherStoreId, Internal, null, newProduct: false);

        Accepted(capture);
        Assert.Equal(first.ProductId, capture.ProductId);
        Assert.Equal(1, (await NewContext().ShelfCode.SingleAsync()).ConfirmationCount);
        Assert.Equal(0, _extractor.Calls);
    }

    [Fact]
    public async Task Process_ShelfCodeAloneLinkedInAnotherChain_NeedsReview()
    {
        var storeId = await Arrange();
        var rimiId = await AddStore(chain: "Rimi", name: "TEST Rimi", latitude: 59.41);
        Accepted(await Capture(storeId, Internal, Eggs));

        var capture = await Capture(rimiId, Internal, null);

        Assert.Equal(CaptureStatusConstants.NeedsReview, capture.Status);
        Assert.Contains(ProductIdentity.UnknownShelfCode(Internal), capture.ReviewReasons);
    }

    [Fact]
    public async Task Process_ShelfCodeIsTheGtinOfAnotherProduct_NeedsReview()
    {
        var storeId = await Arrange();
        Accepted(await Capture(storeId, Pens, null));

        var capture = await Capture(storeId, Pens, Eggs);

        Assert.Equal(CaptureStatusConstants.NeedsReview, capture.Status);
        Assert.Contains(ProductIdentity.ShelfCodeIsAnotherProduct, capture.ReviewReasons);
        Assert.Empty(await NewContext().ShelfCode.ToListAsync());
        Assert.Equal(1, await NewContext().Product.CountAsync());
    }

    [Fact]
    public async Task Process_ShelfCodeLinkedToAnotherProductInTheScope_NeedsReview()
    {
        var storeId = await Arrange();
        Accepted(await Capture(storeId, Internal, Eggs));

        var capture = await Capture(storeId, Internal, Coffee);

        Assert.Equal(CaptureStatusConstants.NeedsReview, capture.Status);
        Assert.Contains(ProductIdentity.ShelfCodeLinkedToAnotherProductAtChain, capture.ReviewReasons);
        var link = Assert.Single(await NewContext().ShelfCode.Include(x => x.Product).ToListAsync());
        Assert.Equal("04740489001544", link.Product.Gtin);
        Assert.Equal(1, link.ConfirmationCount);
    }

    [Fact]
    public async Task Process_StoreWithoutAChain_LinksTheCodeToTheStoreOnly()
    {
        var storeId = await Arrange(chain: null);
        var neighbourId = await AddStore(name: "TEST corner shop", latitude: 59.41);

        Accepted(await Capture(storeId, Internal, Eggs));
        var elsewhere = await Capture(neighbourId, Internal, null);

        var link = Assert.Single(await NewContext().ShelfCode.ToListAsync());
        Assert.Equal(($"store:{storeId:D}", storeId, (string?)null), (link.ScopeKey, link.StoreId, link.Chain));
        Assert.Contains(ProductIdentity.UnknownShelfCode(Internal), elsewhere.ReviewReasons);
    }

    [Fact]
    public async Task Process_ShelfCodeEqualToTheProductGtin_StoresNoLink()
    {
        var capture = await Capture(await Arrange(), "0" + Eggs, Eggs);

        Accepted(capture);
        Assert.Empty(await NewContext().ShelfCode.ToListAsync());
    }

    [Fact]
    public async Task Process_ShelfCodeAloneThatLooksLikeAGtin_PrefersTheLinkToANewProduct()
    {
        var storeId = await Arrange();
        Accepted(await Capture(storeId, "0000050457403", Eggs));

        var capture = await Capture(storeId, "50457403", null, newProduct: false);

        Accepted(capture);
        Assert.Equal(1, await NewContext().Product.CountAsync());
    }

    [Fact]
    public async Task Process_KnownProductBarcodeWithTypedPriceAndNoPhoto_IsAccepted()
    {
        var storeId = await Arrange();
        Accepted(await Capture(storeId, null, Eggs));

        var capture = await Capture(storeId, null, Eggs, newProduct: false);

        Accepted(capture);
        Assert.Equal(6, capture.Quantity);
        Assert.Equal(0, _extractor.Calls);
    }

    [Fact]
    public async Task Process_NoBarcodeAtAll_NeedsReview()
    {
        var storeId = await Arrange();
        _extractor.Read(new DbEntity.CaptureExtraction { Price = 1m, CurrencyCode = "EUR" });
        var model = new CaptureCreateModel { ClientCaptureId = Guid.NewGuid(), StoreId = storeId, ObservedAt = new LocalDateTime(2026, 12, 14, 11, 5) };
        var id = (await new CaptureService(Configuration(), _photos).Create(model, TestPhoto.Jpeg())).CaptureId;

        var capture = await Run(id);

        Assert.Contains(ProductIdentity.NoBarcode, capture.ReviewReasons);
    }

    [Fact]
    public async Task Lookup_WithTheStore_FindsTheProductThroughItsShelfCode()
    {
        var storeId = await Arrange();
        var otherStoreId = await AddStore(chain: "prisma", name: "TEST Prisma Mustamäe", latitude: 59.41);
        var rimiId = await AddStore(chain: "Rimi", name: "TEST Rimi", latitude: 59.42);
        var accepted = await Capture(storeId, Internal, Eggs);
        Accepted(accepted);
        var sut = new ProductService(Configuration());

        Assert.Equal(accepted.ProductId, (await sut.Get(Internal, otherStoreId)).Item!.ProductId);
        Assert.Equal(accepted.ProductId, (await sut.Get(Eggs, rimiId)).Item!.ProductId);
        Assert.True((await sut.Get(Internal, null)).InError);
        Assert.True((await sut.Get(Internal, rimiId)).InError);
        Assert.True((await sut.Get(Internal, Guid.NewGuid())).InError);
    }

    [Fact]
    public async Task StoreModels_CarryTheShelfCodeScope()
    {
        User.UserId = await AddContributor();
        var sut = new StoreService(Configuration());

        var chain = await sut.Create(new StoreCreateModel { Name = "TEST Prisma", Chain = " Prisma ", Latitude = 59.437, Longitude = 24.7536, CountryCode = "ee", City = "Tallinn" });
        var single = await sut.Create(new StoreCreateModel { Name = "TEST corner shop", Latitude = 59.437, Longitude = 24.7536, CountryCode = "EE", City = "Tallinn" });
        var nearby = await new StoreService(Configuration()).GetNearby(new NearbyStoreQueryModel { Latitude = 59.437, Longitude = 24.7536 });

        Assert.Equal("chain:EE:PRISMA", chain.ShelfCodeScope);
        Assert.Equal($"store:{single.StoreId:D}", single.ShelfCodeScope);
        Assert.Equal(["chain:EE:PRISMA", $"store:{single.StoreId:D}"], nearby.Items.Select(x => x.ShelfCodeScope).Order());
    }
}
