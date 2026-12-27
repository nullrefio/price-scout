using System.Text;

namespace Nullref.Inflation.StoreImport.Tests;

public static class Places
{
    /// <summary>One metre of latitude in degrees.</summary>
    public const double Metre = 1d / 111_195d;

    public static SourcePlace Osm(string id, string? name, double latitude, double longitude = 24.7450, string? brand = null, string? city = "Tallinn", string? op = null, string? state = null, string shop = "supermarket")
        => new(StoreSourceConstants.OpenStreetMap, id, name, brand, op, latitude, longitude, city, state, shop);

    public static SourcePlace Overture(string id, string? name, double latitude, double longitude = 24.7450, string? brand = null, string? city = null, string? region = null, double confidence = 0.9)
        => new(StoreSourceConstants.Overture, id, name, brand, null, latitude, longitude, city, region, "grocery_store", confidence);

    public static CityResolver Tallinn => new([new PlaceNode("Tallinn", "city", 59.4370, 24.7450, null)]);
}

public class StoreMergerTests
{
    [Fact]
    public void Merge_OvertureNearAnOsmShopOfTheSameName_IsOneStoreWithOsmPrimary()
    {
        var merger = new StoreMerger(CountryProfile.Estonia, Places.Tallinn);

        var stores = merger.Merge([Places.Osm("node/1", "Rimi", 59.4370, city: null)], [Places.Overture("ov-1", "Telliskivi Rimi", 59.4370 + (60 * Places.Metre), city: "Tallinn")]);

        var store = Assert.Single(stores);
        Assert.Equal(StoreSourceConstants.OpenStreetMap, store.Primary.Source);
        Assert.Equal("Rimi", store.Name);
        Assert.Equal(["node/1", "ov-1"], store.Members.Select(x => x.SourceId));
        Assert.Equal("Tallinn", store.City);
        Assert.False(store.CityFromPlace);
        Assert.Equal(1, merger.Report.OvertureMatchedToOpenStreetMap);
    }

    [Fact]
    public void Merge_Address_OpenStreetMapFirstAndOvertureFillsTheGaps()
    {
        var osm = Places.Osm("node/1", "Rimi", 59.4370) with { Street = "Narva maantee", HouseNumber = "7" };
        var ovt = Places.Overture("ov-1", "Rimi", 59.4370) with { Street = "Narva mnt 7b", PostalCode = "10117" };

        var store = Assert.Single(new StoreMerger(CountryProfile.Estonia, Places.Tallinn).Merge([osm], [ovt]));

        Assert.Equal("Narva maantee 7", store.Address);
        Assert.Equal("10117", store.PostalCode);

        var filled = Assert.Single(new StoreMerger(CountryProfile.Estonia, Places.Tallinn).Merge([Places.Osm("node/1", "Rimi", 59.4370)], [ovt]));

        Assert.Equal("Narva mnt 7b", filled.Address);
    }

    [Fact]
    public void FromOpenStreetMap_HouseNumberWithoutAStreet_GivesNoAddress()
    {
        var tags = new Dictionary<string, string> { ["addr:housenumber"] = "3" };

        var place = SourcePlace.FromOpenStreetMap("node/1", x => tags.GetValueOrDefault(x), "supermarket", 59.4370, 24.7450, null);

        Assert.Null(place.Street);
        Assert.Null(place.HouseNumber);
    }

    [Fact]
    public void Merge_SameNameFartherThan75Metres_StaysTwoStores()
    {
        var merger = new StoreMerger(CountryProfile.Estonia, Places.Tallinn);

        var stores = merger.Merge([Places.Osm("node/1", "Rimi", 59.4370)], [Places.Overture("ov-1", "Rimi", 59.4370 + (80 * Places.Metre))]);

        Assert.Equal(2, stores.Count);
    }

    [Fact]
    public void Merge_OvertureFillsTheChain_InOsmSpelling()
    {
        var merger = new StoreMerger(CountryProfile.Estonia, Places.Tallinn);

        var stores = merger.Merge(
            [Places.Osm("node/1", "Selver", 59.4370, brand: "Selver"), Places.Osm("node/2", "Kadaka Selver", 59.4500)],
            [Places.Overture("ov-2", "Kadaka Selver", 59.4500, brand: "SELVER")]);

        Assert.All(stores, x => Assert.Equal("Selver", x.Chain));
    }

    [Fact]
    public void Geofabrik_ReadsShopNodesShopBuildingsAndSettlements()
    {
        var file = Path.Combine(Path.GetTempPath(), $"{Guid.NewGuid():N}.osm.pbf");
        try
        {
            var elements = new List<OsmSharp.OsmGeo>
            {
                new OsmSharp.Node { Id = 1, Latitude = 56.0, Longitude = 24.0, Tags = new OsmSharp.Tags.TagsCollection { { "shop", "supermarket" }, { "name", "Rimi" }, { "brand", "Rimi" }, { "addr:city", "Rīga" } } },
                new OsmSharp.Node { Id = 2, Latitude = 56.1, Longitude = 24.1, Tags = new OsmSharp.Tags.TagsCollection { { "shop", "clothes" }, { "name", "Boutique" } } },
                new OsmSharp.Node { Id = 3, Latitude = 56.2, Longitude = 24.2, Tags = new OsmSharp.Tags.TagsCollection { { "place", "town" }, { "name", "Cēsis" } } },
                new OsmSharp.Node { Id = 10, Latitude = 57.0, Longitude = 25.0 },
                new OsmSharp.Node { Id = 11, Latitude = 57.2, Longitude = 25.4 },
                new OsmSharp.Way { Id = 100, Nodes = [10, 11], Tags = new OsmSharp.Tags.TagsCollection { { "shop", "convenience" }, { "name", "Mego" }, { "operator", "Mego SIA" } } },
            };
            using (var stream = File.Create(file))
            {
                var target = new OsmSharp.Streams.PBFOsmStreamTarget(stream);
                target.Initialize();
                foreach (var element in elements)
                {
                    if (element is OsmSharp.Node node)
                    {
                        target.AddNode(node);
                    }
                    else
                    {
                        target.AddWay((OsmSharp.Way)element);
                    }
                }
                target.Flush();
                target.Close();
            }

            var result = GeofabrikSource.Parse(file, null, CancellationToken.None);

            Assert.Equal(["node/1", "way/100"], result.Shops.Select(x => x.SourceId).Order(StringComparer.Ordinal));
            var building = result.Shops.Single(x => x.SourceId == "way/100");
            Assert.Equal((57.1, 25.2, "Mego SIA"), (Math.Round(building.Latitude, 5), Math.Round(building.Longitude, 5), building.Operator));
            Assert.Equal("Rīga", result.Shops.Single(x => x.SourceId == "node/1").City);
            Assert.Equal("Cēsis", Assert.Single(result.Places).Name);
        }
        finally
        {
            File.Delete(file);
        }
    }

    [Fact]
    public void Merge_ANameManyShopsShare_IsTheChainWhereNoBrandIsTagged()
    {
        var merger = new StoreMerger(CountryProfile.Latvia, Places.Tallinn);
        var osm = Enumerable.Range(0, 5).Select(i => Places.Osm($"node/{i}", "top!", 56.95 + (i * 0.05), 24.10, city: "Rīga")).ToList();
        osm.AddRange(Enumerable.Range(10, 4).Select(i => Places.Osm($"node/{i}", "Grocery Store", 57.2 + (i * 0.05), 24.10, city: "Rīga")));
        osm.Add(Places.Osm("node/20", "Vegset", 56.5, 24.10, city: "Rīga"));

        var stores = merger.Merge(osm, []);

        Assert.All(stores.Where(x => x.Name == "top!"), x => Assert.Equal("top!", x.Chain));
        Assert.All(stores.Where(x => x.Name == "Grocery Store"), x => Assert.Null(x.Chain));
        Assert.Null(stores.Single(x => x.Name == "Vegset").Chain);
    }

    [Fact]
    public void Countries_HaveUniqueCodesAndBoxesThatAreOrdered()
    {
        var all = CountryProfile.All;

        Assert.Equal(all.Count, all.Select(x => x.Code).Distinct().Count());
        Assert.All(all, x => Assert.All(x.Boxes, b => Assert.True(b.MinLatitude < b.MaxLatitude && b.MinLongitude < b.MaxLongitude, x.Code)));
        Assert.Equal("CA", CountryProfile.Find("ca")!.Code);
        Assert.True(CountryProfile.Find("CA")!.HasStates);
        Assert.Null(CountryProfile.Find("ZZ"));
    }

    [Theory]
    [InlineData("Krimuldas pagasts", false)]
    [InlineData("Harku vald", false)]
    [InlineData("Cēsu novads", false)]
    [InlineData("Rīga", true)]
    public void IsCity_RuralMunicipalitiesAreNot(string locality, bool expected) => Assert.Equal(expected, StoreMerger.IsCity(locality));

    [Fact]
    public void Merge_OperatorSpellingAKnownBrand_IsTheChain()
    {
        var merger = new StoreMerger(CountryProfile.Estonia, Places.Tallinn);
        var branded = Enumerable.Range(1, StoreMerger.OperatorChainMinimumBrandCount).Select(x => Places.Osm($"node/{x}", "Coop", 59.40 + (x * 0.01), brand: "Coop")).ToList();

        var stores = merger.Merge([.. branded, Places.Osm("node/9", "Küla pood", 59.30, op: "COOP AS"), Places.Osm("node/10", "Muu pood", 59.31, op: "Juhan Tamm")], []);

        Assert.Equal("Coop", stores.Single(x => x.Primary.SourceId == "node/9").Chain);
        Assert.Null(stores.Single(x => x.Primary.SourceId == "node/10").Chain);
    }

    [Fact]
    public void Merge_NoCityAnywhere_TakesTheNearestSettlement()
    {
        var merger = new StoreMerger(CountryProfile.Estonia, Places.Tallinn);

        var stores = merger.Merge([Places.Osm("node/1", "Rimi", 59.4400, city: null)], [Places.Overture("ov-1", "Selver", 59.4300, city: "Harku vald")]);

        Assert.All(stores, x => Assert.Equal("Tallinn", x.City));
        Assert.All(stores, x => Assert.True(x.CityFromPlace));
        Assert.Equal(2, merger.Report.CitiesFromPlaces);
    }

    [Fact]
    public void Merge_UnitedStates_StateFromSubdivisionRegionOrNearestPlace()
    {
        var cities = new CityResolver([new PlaceNode("Seattle", "city", 47.6062, -122.3321, "US-WA")]);
        var merger = new StoreMerger(CountryProfile.UnitedStates, cities);

        var stores = merger.Merge(
            [Places.Osm("node/1", "Safeway", 47.6100, -122.3300, city: "Seattle", state: "US-WA")],
            [Places.Overture("ov-1", "QFC", 47.6200, -122.3300, city: "Seattle", region: "WA"), Places.Overture("ov-2", "Grocery Outlet", 47.6000, -122.3300, city: "Seattle")]);

        Assert.All(stores, x => Assert.Equal("Washington", x.State));
        Assert.All(stores, x => Assert.Equal("US", x.CountryCode));
    }

    [Fact]
    public void Merge_InsaneInput_IsSkippedWithAReason()
    {
        var merger = new StoreMerger(CountryProfile.Estonia, Places.Tallinn);

        var stores = merger.Merge(
            [Places.Osm("node/1", null, 59.4370), Places.Osm("node/2", "Rimi", 60.17, 24.94), Places.Osm("node/3", "Rimi", 59.4370), Places.Osm("node/3", "Rimi", 59.4370)],
            [Places.Overture("ov-1", "7-Eleven - Closed", 59.30)]);

        Assert.Single(stores);
        Assert.Equal(1, merger.Report.Skipped["OpenStreetMap: no name and no brand"]);
        Assert.Equal(1, merger.Report.Skipped["OpenStreetMap: outside the country's bounding area"]);
        Assert.Equal(1, merger.Report.Skipped["OpenStreetMap: returned twice (on a subdivision border)"]);
        Assert.Equal(1, merger.Report.Skipped["Overture: name says closed"]);
    }

    [Fact]
    public void Merge_OvertureCompanyName_IsSkipped()
    {
        var merger = new StoreMerger(CountryProfile.Estonia, Places.Tallinn);

        var stores = merger.Merge([], [Places.Overture("ov-1", "Figuraata OÜ", 59.40), Places.Overture("ov-2", "Bambona AS", 59.41, brand: "Bambona"), Places.Overture("ov-3", "Tespi", 59.42)]);

        Assert.Equal(["ov-2", "ov-3"], stores.Select(x => x.Primary.SourceId).Order());
        Assert.Equal(1, merger.Report.Skipped["Overture: name is a company (ends in a legal form), not a shop"]);
    }

    [Fact]
    public void Merge_OsmOutline_MatchesOvertureUpTo150Metres()
    {
        var merger = new StoreMerger(CountryProfile.Estonia, Places.Tallinn);

        var stores = merger.Merge([Places.Osm("way/5", "Lidl", 59.4370, brand: "Lidl")], [Places.Overture("ov-1", "Lidl", 59.4370 + (107 * Places.Metre))]);

        Assert.Single(stores);
    }

    [Fact]
    public void Merge_DuplicateOverturePlaces_AreOneStore()
    {
        var merger = new StoreMerger(CountryProfile.Estonia, Places.Tallinn);

        var stores = merger.Merge([], [Places.Overture("ov-1", "Selver", 59.4370, confidence: 0.99), Places.Overture("ov-2", "SELVER", 59.4370 + (20 * Places.Metre), confidence: 0.7)]);

        var store = Assert.Single(stores);
        Assert.Equal("ov-1", store.Primary.SourceId);
        Assert.Equal(1, merger.Report.OvertureDuplicates);
    }
}

public class OverpassSourceTests
{
    private const string Reply = """
        {"version":0.6,"elements":[
          {"type":"node","id":1,"lat":59.437,"lon":24.745,"tags":{"shop":"supermarket","name":" Rimi ","brand":"Rimi","addr:city":"Tallinn"}},
          {"type":"way","id":2,"center":{"lat":59.44,"lon":24.75},"tags":{"shop":"convenience","name":"Circle K","amenity":"fuel"}},
          {"type":"node","id":3,"lat":59.43,"lon":24.74,"tags":{"amenity":"fuel","name":"Neste"}},
          {"type":"node","id":4,"lat":59.43,"lon":24.74,"tags":{"shop":"deli","name":"Deli"}},
          {"type":"node","id":5,"lat":59.437,"lon":24.745,"tags":{"place":"city","name":"Tallinn"}},
          {"type":"node","id":6,"lat":59.4,"lon":24.7,"tags":{"place":"suburb","name":"Kesklinn"}}
        ]}
        """;

    [Fact]
    public void Parse_Reply_GivesGroceryShopsAndSettlements()
    {
        using var stream = new MemoryStream(Encoding.UTF8.GetBytes(Reply));

        var result = OverpassSource.Parse(stream, "US-WA");

        Assert.Equal(["node/1", "way/2"], result.Shops.Select(x => x.SourceId));
        Assert.Equal("Rimi", result.Shops[0].Name);
        Assert.Equal("Tallinn", result.Shops[0].City);
        Assert.Equal(59.44, result.Shops[1].Latitude);
        Assert.All(result.Shops, x => Assert.Equal("US-WA", x.StateCode));
        Assert.Equal(["Tallinn"], result.Places.Select(x => x.Name));
    }

    [Fact]
    public void Query_Subdivision_UsesItsIsoArea()
    {
        var query = OverpassSource.Query("US", new Subdivision("US-WA", "Washington"));

        Assert.Contains("area[\"ISO3166-2\"=\"US-WA\"][admin_level=4]", query);
        Assert.Contains("^(convenience|department_store|general|greengrocer|grocery|supermarket|variety_store|wholesale)$", query);
        Assert.Contains("out center tags qt;", query);
    }

    [Fact]
    public void Query_Country_UsesItsIsoArea()
    {
        Assert.Contains("area[\"ISO3166-1\"=\"EE\"][admin_level=2]", OverpassSource.Query("EE", CountryProfile.Estonia.Subdivisions[0]));
    }

    [Fact]
    public void OvertureSelectSql_FiltersByBoxCountryConfidenceAndCategory()
    {
        var sql = OvertureSource.SelectSql("2026-11-18.0", CountryProfile.Estonia);

        Assert.Contains("s3://overturemaps-us-west-2/release/2026-11-18.0/theme=places/type=place/*", sql);
        Assert.Contains("addresses[1].country = 'EE'", sql);
        Assert.Contains("confidence >= 0.5", sql);
        Assert.Contains("'grocery_store'", sql);
        Assert.DoesNotContain("'warehouse_club_store'", sql);
    }
}
