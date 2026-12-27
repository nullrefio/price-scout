using Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Catalog.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class CatalogServiceTests : TestBase
{
    private static readonly DateTime Start = new(2026, 12, 14, 9, 0, 0, DateTimeKind.Utc);

    private CatalogService Sut() => new(Configuration());

    /// <summary>Saves a product whose last-modified time is <paramref name="stamp"/>.</summary>
    private async Task<Guid> AddProduct(DateTime stamp, string gtin)
    {
        var context = NewContext();
        context.CurrentDate = () => stamp;
        var product = new DbEntity.Product { Gtin = gtin, NameRaw = $"P{gtin}", Quantity = 1, Unit = UnitConstants.Piece };
        context.Product.Add(product);
        await context.SaveChangesAsync();
        return product.Id;
    }

    private async Task<List<Guid>> AddProducts(int count, Func<int, DateTime> stamp)
    {
        var ids = new List<Guid>();
        for (var i = 0; i < count; i++)
        {
            ids.Add(await AddProduct(stamp(i), (10000000000000 + i).ToString()));
        }

        return ids;
    }

    /// <summary>Pages until <c>hasMore</c> is false, as the phone does.</summary>
    private async Task<(List<Guid> Ids, string? Cursor, int Pages)> Sync(string? after, int limit)
    {
        var ids = new List<Guid>();
        var pages = 0;
        while (true)
        {
            var page = await Sut().GetProducts(new CatalogQueryModel { After = after, Limit = limit });
            pages++;
            ids.AddRange(page.Items.Select(x => x.ProductId));
            after = page.Cursor;
            if (!page.HasMore)
            {
                return (ids, after, pages);
            }
        }
    }

    [Fact]
    public async Task GetProducts_PagedWithTiedTimes_ReturnsEveryRowOnceInOrder()
    {
        // Pairs of rows share a modified time, so the id breaks ties inside and across pages.
        var ids = await AddProducts(9, i => Start.AddSeconds(i / 2));
        Dates.CurrentDate = Start.AddHours(1);

        var (synced, cursor, pages) = await Sync(null, 2);

        var expected = (await NewContext().Product.OrderBy(x => x.ModifiedTimestamp).ThenBy(x => x.Id).Select(x => x.Id).ToListAsync());
        Assert.Equal(expected, synced);
        Assert.Equal(ids.Order(), synced.Order());
        Assert.Equal(5, pages);
        Assert.NotNull(cursor);
    }

    [Fact]
    public async Task GetProducts_NothingChanged_KeepsTheCursorAndReturnsNothing()
    {
        await AddProducts(3, i => Start.AddSeconds(i));
        Dates.CurrentDate = Start.AddHours(1);
        var (_, cursor, _) = await Sync(null, 1000);

        var again = await Sut().GetProducts(new CatalogQueryModel { After = cursor });

        Assert.Empty(again.Items);
        Assert.False(again.HasMore);
        Assert.Equal(cursor, again.Cursor);
    }

    [Fact]
    public async Task GetProducts_EmptyCatalog_HasNoCursor()
    {
        var page = await Sut().GetProducts(new CatalogQueryModel());

        Assert.Empty(page.Items);
        Assert.Null(page.Cursor);
        Assert.False(page.HasMore);
    }

    [Fact]
    public async Task GetProducts_RowNewerThanTheSettleWindow_WaitsAndIsThenReturnedAfterTheCursor()
    {
        await AddProducts(2, i => Start.AddSeconds(i));
        var late = await AddProduct(Start.AddMinutes(10), "20000000000000");
        Dates.CurrentDate = Start.AddMinutes(11);

        var (first, cursor, _) = await Sync(null, 1000);
        Dates.CurrentDate = Start.AddMinutes(12).AddSeconds(1);
        var (second, _, _) = await Sync(cursor, 1000);

        Assert.Equal(2, first.Count);
        Assert.DoesNotContain(late, first);
        Assert.Equal([late], second);
    }

    [Fact]
    public async Task GetProducts_RowStampedExactlyAtTheWindowEdge_IsNotYetReturned()
    {
        await AddProduct(Start, "20000000000000");
        Dates.CurrentDate = Start + CatalogService.SettleWindow;

        Assert.Empty((await Sut().GetProducts(new CatalogQueryModel())).Items);
    }

    [Fact]
    public async Task GetProducts_EditedProduct_ComesAgainAfterTheCursor()
    {
        var ids = await AddProducts(3, i => Start.AddSeconds(i));
        Dates.CurrentDate = Start.AddHours(1);
        var (_, cursor, _) = await Sync(null, 1000);

        var context = NewContext();
        context.CurrentDate = () => Start.AddHours(1);
        var product = await context.Product.SingleAsync(x => x.Id == ids[0]);
        product.NameEn = "Edited";
        await context.SaveChangesAsync();
        Dates.CurrentDate = Start.AddHours(2);

        var page = await Sut().GetProducts(new CatalogQueryModel { After = cursor });

        var item = Assert.Single(page.Items);
        Assert.Equal((ids[0], "Edited"), (item.ProductId, item.NameEn));
    }

    [Fact]
    public async Task GetProducts_NoLimit_ReturnsTheDefaultOf1000()
    {
        await AddProducts(CatalogQueryModel.DefaultLimit + 1, i => Start.AddMilliseconds(i));
        Dates.CurrentDate = Start.AddHours(1);

        var page = await Sut().GetProducts(new CatalogQueryModel());
        var rest = await Sut().GetProducts(new CatalogQueryModel { After = page.Cursor, Limit = CatalogQueryModel.MaxLimit });

        Assert.Equal(CatalogQueryModel.DefaultLimit, page.Items.Count);
        Assert.True(page.HasMore);
        Assert.Single(rest.Items);
        Assert.False(rest.HasMore);
    }

    [Theory]
    [InlineData(0, null)]
    [InlineData(CatalogQueryModel.MaxLimit + 1, null)]
    [InlineData(10, "not-a-cursor")]
    public async Task GetProducts_LimitOutOfRangeOrForeignCursor_IsRefused(int limit, string? after)
        => await Assert.ThrowsAsync<RequestValidationException>(() => Sut().GetProducts(new CatalogQueryModel { Limit = limit, After = after }));

    [Fact]
    public async Task GetShelfCodes_PagesWithTheProductGtin()
    {
        var productId = await AddProduct(Start, "04740489001544");
        for (var i = 0; i < 3; i++)
        {
            var context = NewContext();
            context.CurrentDate = () => Start.AddSeconds(i);
            context.ShelfCode.Add(new DbEntity.ShelfCode { Code = $"55501{i}", ScopeKey = "chain:EE:PRISMA", ProductId = productId, CountryCode = "EE", Chain = "PRISMA", ConfirmationCount = 1 });
            await context.SaveChangesAsync();
        }

        Dates.CurrentDate = Start.AddHours(1);

        var first = await Sut().GetShelfCodes(new CatalogQueryModel { Limit = 2 });
        var second = await Sut().GetShelfCodes(new CatalogQueryModel { Limit = 2, After = first.Cursor });

        Assert.True(first.HasMore);
        Assert.False(second.HasMore);
        Assert.Equal(["555010", "555011", "555012"], first.Items.Concat(second.Items).Select(x => x.Code));
        Assert.All(first.Items.Concat(second.Items), x => Assert.Equal(("chain:EE:PRISMA", "04740489001544", productId), (x.ScopeKey, x.Gtin, x.ProductId)));
    }
}
