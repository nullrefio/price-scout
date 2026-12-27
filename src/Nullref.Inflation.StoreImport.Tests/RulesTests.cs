namespace Nullref.Inflation.StoreImport.Tests;

public class GroceryCategoriesTests
{
    [Fact]
    public void OpenStreetMapShops_AreTheAgreedList()
    {
        Assert.Equal(["convenience", "department_store", "general", "greengrocer", "grocery", "supermarket", "variety_store", "wholesale"], GroceryCategories.OpenStreetMapShops.Order(StringComparer.Ordinal));
    }

    [Theory]
    [InlineData("grocery_store", true)]
    [InlineData("convenience_store", true)]
    [InlineData("superstore", true)]
    [InlineData("discount_store", true)]
    [InlineData("department_store", true)]
    [InlineData("wholesale_grocer", true)]
    [InlineData("produce_store", true)]
    [InlineData("warehouse_club_store", false)]
    [InlineData("specialty_foods_store", false)]
    [InlineData("shopping", false)]
    [InlineData("gas_station", false)]
    public void OvertureCategory_PrimaryAlone_CountsOnlyListedCategories(string primary, bool counts)
    {
        Assert.Equal(counts, GroceryCategories.OvertureCategory(primary, ["shopping", primary], null) is not null);
    }

    [Fact]
    public void OvertureCategory_BelowGroceryStore_Counts()
    {
        Assert.Equal("korean_grocery_store", GroceryCategories.OvertureCategory("korean_grocery_store", ["shopping", "food_and_beverage_store", "grocery_store", "korean_grocery_store"], null));
    }

    [Fact]
    public void OvertureCategory_GasStationWithAGroceryAlternate_Counts()
    {
        Assert.Equal("gas_station", GroceryCategories.OvertureCategory("gas_station", ["travel_and_transportation", "fueling_station", "gas_station"], ["convenience_store"]));
        Assert.Null(GroceryCategories.OvertureCategory("gas_station", ["travel_and_transportation", "fueling_station", "gas_station"], ["car_wash"]));
        Assert.Null(GroceryCategories.OvertureCategory("gas_station", ["travel_and_transportation", "fueling_station", "gas_station"], null));
    }

    [Fact]
    public void IsGroceryShop_FuelStationWithoutShopTag_DoesNotCount()
    {
        Assert.False(GroceryCategories.IsGroceryShop(null));
        Assert.False(GroceryCategories.IsGroceryShop("deli"));
        Assert.True(GroceryCategories.IsGroceryShop("convenience"));
    }
}

public class CountryProfileTests
{
    [Theory]
    [InlineData("US-WA", "Washington")]
    [InlineData("WA", "Washington")]
    [InlineData("us-wa", "Washington")]
    [InlineData("US-DC", "District of Columbia")]
    [InlineData("US-PR", null)]
    [InlineData("Washington", null)]
    [InlineData(null, null)]
    public void StateName_UnitedStates_GivesTheFullNameAsThePhoneWrites(string? code, string? expected)
    {
        Assert.Equal(expected, CountryProfile.UnitedStates.StateName(code));
    }

    [Fact]
    public void UnitedStates_HasFiftyStatesAndDc()
    {
        Assert.Equal(51, CountryProfile.UnitedStates.Subdivisions.Count);
        Assert.Equal(51, CountryProfile.UnitedStates.Subdivisions.Select(x => x.StateName).Distinct().Count());
    }

    [Fact]
    public void Estonia_HasNoStates()
    {
        Assert.False(CountryProfile.Estonia.HasStates);
        Assert.Null(CountryProfile.Estonia.StateName("EE-37"));
    }

    [Theory]
    [InlineData(59.437, 24.745, true)]
    [InlineData(60.17, 24.94, false)]
    public void Contains_Estonia(double latitude, double longitude, bool expected)
    {
        Assert.Equal(expected, CountryProfile.Estonia.Contains(latitude, longitude));
    }

    [Theory]
    [InlineData(47.61, -122.33, true)]
    [InlineData(61.22, -149.90, true)]
    [InlineData(52.9, 173.2, true)]
    [InlineData(21.31, -157.86, true)]
    [InlineData(18.47, -66.11, false)]
    [InlineData(45.50, -73.57, true)]
    public void Contains_UnitedStates(double latitude, double longitude, bool expected)
    {
        Assert.Equal(expected, CountryProfile.UnitedStates.Contains(latitude, longitude));
    }
}

public class StoreMatchTests
{
    /// <summary>One metre of latitude in degrees.</summary>
    private const double Metre = 1d / 111_195d;

    [Theory]
    [InlineData("Walmart Supercenter #2516", "Walmart")]
    [InlineData("Trader Joe's", "TRADER JOES")]
    [InlineData("Ülemiste Selver", "Ulemiste SELVER")]
    [InlineData("Telliskivi Rimi", "Rimi")]
    [InlineData("Safeway 1234", "Safeway Store")]
    [InlineData("7-Eleven", "7 Eleven")]
    [InlineData("Ikaruse kauplus", "Ikarus")]
    [InlineData("Haabersti Rimi Hyper", "Rimi Hypermarket")]
    [InlineData("Kehra Grossi pood", "Grossi Toidukaubad")]
    public void SameName_Variants_Match(string first, string second)
    {
        Assert.True(NameKey.SameName(first, second));
    }

    [Theory]
    [InlineData("Rimi", "Selver")]
    [InlineData("Coop Konsum", "Coop Maksimarket Keila")]
    [InlineData("A", "A Market")]
    [InlineData("Dollar General", "Dollar Tree")]
    public void SameName_DifferentStores_DoNotMatch(string first, string second)
    {
        Assert.False(NameKey.SameName(first, second));
    }

    [Theory]
    [InlineData("Co-op", "COOP")]
    [InlineData("Selver AS", "SELVER")]
    [InlineData("7-Eleven", "7 eleven")]
    [InlineData("Coop Eesti", "Coop")]
    public void ChainKey_Spellings_AreOneKey(string first, string second)
    {
        Assert.Equal(NameKey.ChainKey(first), NameKey.ChainKey(second));
    }

    [Fact]
    public void IsSameStore_SameNameAt74Metres_Matches()
    {
        Assert.True(StoreMatch.IsSameStore("Rimi", null, "Rimi", null, 74));
        Assert.False(StoreMatch.IsSameStore("Rimi", null, "Rimi", null, 76));
    }

    [Fact]
    public void IsSameStore_NameAgainstBrand_Matches()
    {
        Assert.True(StoreMatch.IsSameStore("Kristiine keskus", "Prisma", "Prisma", null, 50));
    }

    [Fact]
    public void IsSameStore_SameChainDifferentNames_MatchesOnlyWithin40Metres()
    {
        Assert.True(StoreMatch.IsSameStore("Neighborhood Market #5", "Walmart", "Walmart Grocery Pickup", "Walmart", 39));
        Assert.False(StoreMatch.IsSameStore("Neighborhood Market #5", "Walmart", "Store 22", "Walmart", 41));
    }

    [Fact]
    public void ChainKey_Formats_StayApart()
    {
        Assert.NotEqual(NameKey.ChainKey("Maxima"), NameKey.ChainKey("Maxima X"));
    }

    [Fact]
    public void IsSameStore_OutlineCentre_MatchesWithin150Metres()
    {
        Assert.True(StoreMatch.IsSameStore("Lidl", "Lidl", "Lidl", null, 107, area: true));
        Assert.False(StoreMatch.IsSameStore("Lidl", "Lidl", "Lidl", null, 107));
        Assert.False(StoreMatch.IsSameStore("Lidl", "Lidl", "Lidl", null, 151, area: true));
        Assert.True(StoreMatch.IsSameStore("A", "Lidl", "B", "Lidl", 74, area: true));
    }

    [Fact]
    public void IsSameStore_DifferentNamesNoChain_DoNotMatch()
    {
        Assert.False(StoreMatch.IsSameStore("Rimi", null, "Selver", null, 5));
    }

    [Fact]
    public void SpatialGrid_Near_FindsWithinRadiusNearestFirst()
    {
        var grid = new SpatialGrid<string>();
        grid.Add(59.4370, 24.7450, "here");
        grid.Add(59.4370 + (60 * Metre), 24.7450, "60 m");
        grid.Add(59.4370 + (80 * Metre), 24.7450, "80 m");

        var found = grid.Near(59.4370, 24.7450, 75);

        Assert.Equal(["here", "60 m"], found.Select(x => x.Item));
    }

    [Fact]
    public void SpatialGrid_Near_AcrossTheAntimeridian()
    {
        var grid = new SpatialGrid<string>();
        grid.Add(52.0, 179.9995, "east");

        Assert.Single(grid.Near(52.0, -179.9995, 75));
    }
}

public class CityResolverTests
{
    [Fact]
    public void Nearest_CityFartherThanAVillage_TakesTheCity()
    {
        var resolver = new CityResolver([new PlaceNode("Tallinn", "city", 59.4370, 24.7450, null), new PlaceNode("Küla", "village", 59.4370, 24.6700, null)]);

        // 6.0 km from Tallinn's node (1.5 weighted), 1.8 km from the village's (1.8 weighted).
        var outskirts = resolver.Nearest(59.4370, 24.6389);

        // 4.1 km from Tallinn's node (1.0 weighted), 0.1 km from the village's.
        var village = resolver.Nearest(59.4370, 24.6720);

        Assert.Equal("Tallinn", outskirts!.Name);
        Assert.Equal("Küla", village!.Name);
    }

    [Fact]
    public void Nearest_HamletBesideTheStore_BeatsATownFarther()
    {
        var resolver = new CityResolver([new PlaceNode("Hamlet", "hamlet", 47.0, -122.0, "US-WA"), new PlaceNode("Town", "town", 47.0, -122.0 + 0.0250, "US-WA")]);

        // About 300 m from the hamlet (0.6 weighted) and 1.6 km from the town (0.8 weighted).
        var place = resolver.Nearest(47.0, -122.0 + 0.0040);

        Assert.Equal("Hamlet", place!.Name);
    }

    [Fact]
    public void Nearest_NoSettlements_IsNull()
    {
        Assert.Null(new CityResolver([]).Nearest(59.4, 24.7));
    }
}
