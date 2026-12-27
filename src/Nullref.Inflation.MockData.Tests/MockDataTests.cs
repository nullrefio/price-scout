using Microsoft.EntityFrameworkCore;
using Nullref.EFCore.Extensions;
using Nullref.Inflation.DataStorage;
using Nullref.Inflation.Infrastructure;
using Xunit;
using DbEntity = Nullref.Inflation.DataStorage.Entity;

namespace Nullref.Inflation.MockData.Tests;

public class MockDataTests
{
    private static readonly DateTime Today = new(2026, 12, 16, 0, 0, 0, DateTimeKind.Utc);
    private static readonly IReadOnlyList<MockStore> Stores = MockStores.Load();

    private static List<MockVisit> Generate(DateTime today, IReadOnlyList<MockStore>? stores = null)
    {
        var generator = new MockGenerator(stores ?? Stores);
        return generator.Users.SelectMany(x => generator.Visits(x, today)).ToList();
    }

    [Fact]
    public void Stores_SixInEachOfTheFiftyStates()
    {
        Assert.Equal(50, Stores.Select(x => x.State).Distinct().Count());
        Assert.All(Stores.GroupBy(x => x.State), x => Assert.Equal(MockStores.PerState, x.Count()));
        Assert.Equal(Stores.Count, Stores.Select(x => (x.Source, x.SourceId)).Distinct().Count());
    }

    [Fact]
    public void Catalog_FourHundredDistinctProductCodes()
    {
        var products = MockCatalog.Products;

        Assert.Equal(400, products.Count);
        Assert.Equal(400, products.Select(x => x.Barcode).Distinct().Count());
        Assert.Equal(400, products.Select(x => (x.Brand, x.Name)).Distinct().Count());
        Assert.All(products, x => Assert.True(Gtin.IsProductCode(x.Barcode), x.Barcode));
        Assert.All(products, x => Assert.InRange(x.AnnualRate, MockCatalog.MinAnnualRate, MockCatalog.MaxAnnualRate));
    }

    [Fact]
    public void Visits_OnAnotherDayWithStoresReordered_OnlyTheDatesMove()
    {
        var later = new DateTime(2027, 7, 3, 0, 0, 0, DateTimeKind.Utc);
        static object Without(MockScan x, DateTime today) => (x.CaptureId, x.Product.Index, x.Price, x.PriceType, Month: (x.ObservedAt.Year - today.Year) * 12 + x.ObservedAt.Month - today.Month, x.ObservedAt.Day, x.ObservedAt.TimeOfDay);

        var first = Generate(Today);
        var second = Generate(later, Stores.Reverse().ToList());

        Assert.Equal(first.Select(x => (x.SessionId, x.Store.SourceId)), second.Select(x => (x.SessionId, x.Store.SourceId)));
        Assert.Equal(first.SelectMany(x => x.Scans).Select(x => Without(x, Today)), second.SelectMany(x => x.Scans).Select(x => Without(x, later)));
    }

    [Fact]
    public void Visits_EveryStateRecordsEveryStapleTwiceEachMonth()
    {
        var staples = Generate(Today)
            .SelectMany(v => v.Scans.Where(s => s.Product.Tier == MockProductTier.Staple).Select(s => (v.Store.State, s.Product.Index, s.ObservedAt.Year, s.ObservedAt.Month)))
            .GroupBy(x => x)
            .ToList();

        Assert.Equal(50 * MockCatalog.StapleCount * MockGenerator.Months, staples.Count);
        Assert.All(staples, x => Assert.Equal(MockGenerator.UsersPerState, x.Count()));
    }

    [Fact]
    public void Visits_StayInTheTwentyFourMonthsBeforeThisOne()
    {
        var times = Generate(Today).SelectMany(x => x.Scans).Select(x => x.ObservedAt).ToList();

        Assert.True(times.Min() >= MockGenerator.MonthStart(Today, 0));
        Assert.True(times.Max() < MockGenerator.MonthStart(Today, MockGenerator.Months));
    }

    [Fact]
    public void Price_RisesBetweenTwoAndFivePercentAYear()
    {
        foreach (var product in MockCatalog.Products)
        {
            // Twelve months apart over every store, so the monthly wobble averages out.
            var before = Stores.Average(x => MockGenerator.Price(product, x, 0));
            var after = Stores.Average(x => MockGenerator.Price(product, x, 12));

            Assert.InRange((double)(after / before) - 1, 0.018, 0.052);
        }
    }

    [Fact]
    public async Task Seed_Twice_ReplacesItsOwnRowsAndLeavesOthers()
    {
        var stores = Stores.Where(x => x.State is "Alabama" or "Hawaii").ToList();
        var options = new DbContextOptionsBuilder<DataContext>().UseInMemoryDatabase(Guid.NewGuid().ToString()).Options;
        DataContext Context() => new(new ContextStartup(null), options);
        var real = Guid.NewGuid();
        using (var context = Context())
        {
            context.Contributor.Add(new DbEntity.Contributor(real) { SecretHash = "real" });
            await context.SaveChangesAsync();
        }

        MockSeedResult first, second;
        using (var context = Context())
        {
            first = await MockDataSeeder.Seed(context, stores, Today);
        }

        using (var context = Context())
        {
            second = await MockDataSeeder.Seed(context, stores, Today);
        }

        Assert.Equal(first, second);
        using (var context = Context())
        {
            Assert.Equal(second.Captures, await context.Capture.CountAsync());
            Assert.Equal(second.Observations, await context.PriceObservation.CountAsync());
            Assert.Equal(second.Sessions, await context.ScanSession.CountAsync());
            Assert.Equal(400, await context.Product.CountAsync());
            Assert.Equal(12, await context.Store.CountAsync());
            Assert.Equal(5, await context.Contributor.CountAsync());

            await MockDataSeeder.Remove(context, stores);

            Assert.Equal(real, (await context.Contributor.SingleAsync()).Id);
            Assert.Equal(0, await context.Capture.CountAsync());
            Assert.Equal(0, await context.Product.CountAsync());
            Assert.Equal(12, await context.Store.CountAsync());
        }
    }
}
