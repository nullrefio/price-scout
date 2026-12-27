using Microsoft.EntityFrameworkCore.Diagnostics;

namespace Nullref.Inflation.StoreImport.Tests;

public class StoreImporterTests
{
    private readonly DbContextOptions<DataContext> _options = new DbContextOptionsBuilder<DataContext>()
        .UseInMemoryDatabase(Guid.NewGuid().ToString())
        .ConfigureWarnings(x => x.Ignore(InMemoryEventId.TransactionIgnoredWarning))
        .Options;

    private DataContext NewContext() => new(new ContextStartup(StoreImporter.Modifier), _options);

    private StoreImporter Sut() => new(NewContext, NullLogger.Instance, batchSize: 2);

    private static List<MergedStore> Merge(IEnumerable<SourcePlace> osm, IEnumerable<SourcePlace> overture)
        => new StoreMerger(CountryProfile.Estonia, Places.Tallinn).Merge(osm, overture);

    private static List<MergedStore> Input() => Merge(
        [Places.Osm("node/1", "Rimi", 59.4370, brand: "Rimi"), Places.Osm("way/2", "Selver", 59.4500, brand: "Selver"), Places.Osm("node/3", "Kolmas pood", 59.4600)],
        [Places.Overture("ov-1", "Telliskivi Rimi", 59.4370 + (30 * Places.Metre)), Places.Overture("ov-4", "Coop", 59.4700, brand: "Coop")]);

    [Fact]
    public async Task Import_SameInputTwice_SameRowsAndNoDuplicates()
    {
        // Act
        var first = await Sut().Import(CountryProfile.Estonia, Input(), null, false, CancellationToken.None);
        var second = await Sut().Import(CountryProfile.Estonia, Input(), null, false, CancellationToken.None);

        // Assert
        using var context = NewContext();
        Assert.Equal(4, first.Inserted);
        Assert.Equal(0, second.Inserted);
        Assert.Equal(0, second.Updated);
        Assert.Equal(4, second.Unchanged);
        Assert.Equal(4, second.FoundById);
        Assert.Equal(4, await context.Store.CountAsync());
        Assert.Equal(1, await context.StoreSourceMatch.CountAsync());
        Assert.Equal(4, await context.Store.Select(x => x.SourceId).Distinct().CountAsync());
        var rimi = await context.Store.SingleAsync(x => x.SourceId == "node/1");
        Assert.Equal(StoreSourceConstants.OpenStreetMap, rimi.Source);
        Assert.Equal("ov-1", (await context.StoreSourceMatch.SingleAsync()).SourceId);
        Assert.Equal(rimi.Id, (await context.StoreSourceMatch.SingleAsync()).StoreId);
    }

    [Fact]
    public async Task Import_OpenStreetMapIdHeldByAStoreInAnotherCountry_DoesNotPromoteOntoIt()
    {
        // The id is unique across countries, so a border shop first imported from the neighbour must not be taken over.
        Guid overtureStore;
        using (var context = NewContext())
        {
            var foreign = new DbEntity.Store { Name = "Rimi", Latitude = 59.4370, Longitude = 24.7450, CountryCode = "LV", City = "Valka", Source = StoreSourceConstants.OpenStreetMap, SourceId = "node/1" };
            var local = new DbEntity.Store { Name = "Rimi", Latitude = 59.4370, Longitude = 24.7450, CountryCode = "EE", City = "Tallinn", Source = StoreSourceConstants.Overture, SourceId = "ov-1" };
            context.Store.AddRange(foreign, local);
            await context.SaveChangesAsync();
            overtureStore = local.Id;
        }

        var report = await Sut().Import(CountryProfile.Estonia, Merge([Places.Osm("node/1", "Rimi", 59.4370, brand: "Rimi")], [Places.Overture("ov-1", "Rimi", 59.4370)]), null, false, CancellationToken.None);

        using var check = NewContext();
        var kept = await check.Store.SingleAsync(x => x.Id == overtureStore);
        Assert.Equal(1, report.PromotionsBlocked);
        Assert.Equal(0, report.PromotedToOpenStreetMap);
        Assert.Equal(StoreSourceConstants.Overture, kept.Source);
        Assert.Equal("ov-1", kept.SourceId);
    }

    [Fact]
    public async Task Import_ChangedSourceField_UpdatesTheImportedStore()
    {
        await Sut().Import(CountryProfile.Estonia, Input(), null, false, CancellationToken.None);
        var changed = Merge([Places.Osm("node/1", "Rimi Super", 59.4371, brand: "Rimi")], []);

        var report = await Sut().Import(CountryProfile.Estonia, changed, null, false, CancellationToken.None);

        using var context = NewContext();
        var rimi = await context.Store.SingleAsync(x => x.SourceId == "node/1");
        Assert.Equal(1, report.Updated);
        Assert.Equal("Rimi Super", rimi.Name);
        Assert.Equal(59.4371, rimi.Latitude);
    }

    [Fact]
    public async Task Import_PlaceMatchingAPersonsStore_AttachesTheIdAndKeepsTheirFields()
    {
        using (var context = NewContext())
        {
            context.Store.Add(new DbEntity.Store { Name = "rimi telliskivi", Latitude = 59.4371, Longitude = 24.7450, CountryCode = "EE", City = "Tln", Source = StoreSourceConstants.User });
            await context.SaveChangesAsync();
        }

        var report = await Sut().Import(CountryProfile.Estonia, Merge([Places.Osm("node/1", "Rimi", 59.4370, brand: "Rimi")], []), null, false, CancellationToken.None);
        var again = await Sut().Import(CountryProfile.Estonia, Merge([Places.Osm("node/1", "Rimi", 59.4370, brand: "Rimi")], []), null, false, CancellationToken.None);

        using var check = NewContext();
        var store = await check.Store.SingleAsync();
        Assert.Equal(1, report.MatchedToUserStore);
        Assert.Equal(0, report.Inserted);
        Assert.Equal(1, again.FoundById);
        Assert.Equal(0, again.Updated);
        Assert.Equal(StoreSourceConstants.User, store.Source);
        Assert.Null(store.SourceId);
        Assert.Equal("rimi telliskivi", store.Name);
        Assert.Equal("Tln", store.City);
        Assert.Null(store.Chain);
        var match = await check.StoreSourceMatch.SingleAsync();
        Assert.Equal(("node/1", store.Id), (match.SourceId, match.StoreId));
    }

    [Fact]
    public async Task Import_PlaceGoneFromTheSources_IsKeptAndReported()
    {
        await Sut().Import(CountryProfile.Estonia, Input(), null, false, CancellationToken.None);

        var report = await Sut().Import(CountryProfile.Estonia, Merge([Places.Osm("node/1", "Rimi", 59.4370, brand: "Rimi")], [Places.Overture("ov-1", "Telliskivi Rimi", 59.4370 + (30 * Places.Metre))]), null, false, CancellationToken.None);

        using var context = NewContext();
        Assert.Equal(4, await context.Store.CountAsync());
        Assert.Equal(3, report.Disappeared.Count);
        Assert.DoesNotContain(report.Disappeared, x => x.Contains("node/1"));
    }

    [Fact]
    public async Task Import_OsmAppearsForAnOvertureStore_PromotesTheStoreToOsm()
    {
        await Sut().Import(CountryProfile.Estonia, Merge([], [Places.Overture("ov-4", "Coop", 59.4700, brand: "Coop")]), null, false, CancellationToken.None);

        var report = await Sut().Import(CountryProfile.Estonia, Merge([Places.Osm("node/7", "Coop Konsum", 59.4700, brand: "Coop")], [Places.Overture("ov-4", "Coop", 59.4700, brand: "Coop")]), null, false, CancellationToken.None);
        var again = await Sut().Import(CountryProfile.Estonia, Merge([Places.Osm("node/7", "Coop Konsum", 59.4700, brand: "Coop")], [Places.Overture("ov-4", "Coop", 59.4700, brand: "Coop")]), null, false, CancellationToken.None);

        using var context = NewContext();
        var store = await context.Store.SingleAsync();
        Assert.Equal(1, report.PromotedToOpenStreetMap);
        Assert.Equal(0, again.Updated);
        Assert.Equal((StoreSourceConstants.OpenStreetMap, "node/7", "Coop Konsum"), (store.Source, store.SourceId, store.Name));
        Assert.Equal(("ov-4", store.Id), await context.StoreSourceMatch.Select(x => ValueTuple.Create(x.SourceId, x.StoreId)).SingleAsync());
    }

    [Fact]
    public async Task Import_DryRun_WritesNothing()
    {
        var report = await Sut().Import(CountryProfile.Estonia, Input(), null, true, CancellationToken.None);

        using var context = NewContext();
        Assert.Equal(4, report.Inserted);
        Assert.Equal(0, await context.Store.CountAsync());
    }
}
