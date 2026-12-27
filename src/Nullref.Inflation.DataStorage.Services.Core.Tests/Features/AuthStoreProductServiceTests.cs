using Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class AuthServiceTests : TestBase
{
    private AuthService Sut() => new(Configuration(), new JwtSettings { Issuer = "i", Audience = "a", SigningKey = new string('k', 40) });

    private static DeviceSignInModel Device(Guid id, string secret = "0123456789abcdef-secret") => new() { DeviceId = id, DeviceSecret = secret };

    [Fact]
    public async Task CreateToken_NewDeviceThenSameSecret_RegistersOnce()
    {
        var id = Guid.NewGuid();

        var first = await Sut().CreateToken(Device(id));
        var second = await Sut().CreateToken(Device(id));

        Assert.Equal(id, first.ContributorId);
        Assert.Equal(id, second.ContributorId);
        Assert.Equal(new LocalDateTime(2027, 1, 13, 12, 0), first.ExpiresAt);
        var stored = Assert.Single(await NewContext().Contributor.ToListAsync());
        Assert.DoesNotContain("0123456789abcdef-secret", stored.SecretHash);
    }

    [Fact]
    public async Task CreateToken_WrongSecret_IsUnauthorized()
    {
        var id = Guid.NewGuid();
        await Sut().CreateToken(Device(id));

        await Assert.ThrowsAsync<UnauthorizedException>(() => Sut().CreateToken(Device(id, "another-secret-of-length")));
    }

    private AuthService Limited(DeviceRegistrationLimiter limiter, int retentionDays = 30)
        => new(Configuration(), new JwtSettings { Issuer = "i", Audience = "a", SigningKey = new string('k', 40) }, new DeviceRegistrationSettings { PermitLimit = 1, WindowSeconds = 60, AddressRetentionDays = retentionDays }, limiter);

    private static DeviceSignInModel From(string address, Guid? id = null) => new() { DeviceId = id ?? Guid.NewGuid(), DeviceSecret = "0123456789abcdef-secret", ClientAddress = address };

    [Fact]
    public async Task CreateToken_SecondNewDeviceFromOneAddress_IsLimited_ButAKnownDeviceIsNot()
    {
        var limiter = new DeviceRegistrationLimiter();
        var known = Guid.NewGuid();
        await Limited(limiter).CreateToken(From("203.0.113.5", known));

        await Assert.ThrowsAsync<RegistrationLimitedException>(() => Limited(limiter).CreateToken(From("203.0.113.5")));
        var again = await Limited(limiter).CreateToken(From("203.0.113.5", known));
        var elsewhere = await Limited(limiter).CreateToken(From("203.0.113.6"));

        Assert.Equal(known, again.ContributorId);
        Assert.NotEqual(known, elsewhere.ContributorId);
        // The refused device was not stored.
        Assert.Equal(2, await NewContext().Contributor.CountAsync());
    }

    [Fact]
    public async Task CreateToken_StoresTheAddress_UnlessRetentionIsZero()
    {
        await Limited(new DeviceRegistrationLimiter()).CreateToken(From("203.0.113.5"));
        await Limited(new DeviceRegistrationLimiter(), retentionDays: 0).CreateToken(From("203.0.113.6"));

        var addresses = await NewContext().Contributor.Select(x => x.RegistrationAddress).ToListAsync();

        Assert.Contains("203.0.113.5", addresses);
        Assert.Single(addresses, x => x == null);
    }

    [Fact]
    public async Task Cleaner_ClearsOnlyAddressesPastTheRetention()
    {
        var old = new DbEntity.Contributor(Guid.NewGuid()) { SecretHash = "x", RegistrationAddress = "203.0.113.1" };
        var recent = new DbEntity.Contributor(Guid.NewGuid()) { SecretHash = "x", RegistrationAddress = "203.0.113.2" };
        await using (var context = NewContext())
        {
            context.Contributor.AddRange(old, recent);
            await context.SaveChangesAsync();

            // The stamp is the context's to set; the test moves it back, as the days would have.
            context.Entry(old).Property(x => x.CreatedTimestamp).CurrentValue = Dates.CurrentDate.AddDays(-31);
            context.Entry(recent).Property(x => x.CreatedTimestamp).CurrentValue = Dates.CurrentDate.AddDays(-1);
            await context.SaveChangesAsync();
        }

        var cleared = await new RegistrationAddressCleaner(Configuration(), new DeviceRegistrationSettings { AddressRetentionDays = 30 }).Clear();

        var stored = await NewContext().Contributor.ToDictionaryAsync(x => x.Id, x => x.RegistrationAddress);
        Assert.Equal(1, cleared);
        Assert.Null(stored[old.Id]);
        Assert.Equal("203.0.113.2", stored[recent.Id]);
    }

    [Theory]
    [InlineData("2001:db8:1:2:aaaa:bbbb:cccc:dddd", "2001:db8:1:2::/64")]
    [InlineData("2001:db8:1:2:1111:2222:3333:4444", "2001:db8:1:2::/64")]
    [InlineData("::ffff:203.0.113.5", "203.0.113.5")]
    [InlineData("203.0.113.5", "203.0.113.5")]
    public void Limiter_CountsAnIPv6AddressByItsFirst64Bits(string address, string key)
        => Assert.Equal(key, DeviceRegistrationLimiter.Key(address));

    [Fact]
    public void Limiter_ForgetsAnAddressAfterTheWindow()
    {
        var limiter = new DeviceRegistrationLimiter();
        var now = new DateTime(2026, 12, 18, 12, 0, 0, DateTimeKind.Utc);

        Assert.True(limiter.TryAcquire("203.0.113.5", 1, TimeSpan.FromSeconds(60), now));
        Assert.False(limiter.TryAcquire("203.0.113.5", 1, TimeSpan.FromSeconds(60), now.AddSeconds(59)));
        Assert.True(limiter.TryAcquire("203.0.113.5", 1, TimeSpan.FromSeconds(60), now.AddSeconds(61)));
        Assert.True(limiter.TryAcquire("203.0.113.9", 0, TimeSpan.FromSeconds(60), now));
    }

    [Fact]
    public async Task CreateToken_ShortSecret_IsRefused()
        => await Assert.ThrowsAsync<RequestValidationException>(() => Sut().CreateToken(Device(Guid.NewGuid(), "short")));
}

public class StoreServiceTests : TestBase
{
    private StoreService Sut() => new(Configuration());

    private static StoreCreateModel Model(string name, double latitude) => new() { Name = name, Latitude = latitude, Longitude = 24.7536, CountryCode = "ee", City = " Tallinn " };

    [Fact]
    public async Task Create_SameNameWithin75Metres_ReturnsTheExistingStore()
    {
        User.UserId = await AddContributor();
        var first = await Sut().Create(Model("TEST Rimi", 59.4370));

        var near = await Sut().Create(Model("test rimi", 59.4375));
        var far = await Sut().Create(Model("TEST Rimi", 59.4380));

        Assert.Equal(first.StoreId, near.StoreId);
        Assert.NotEqual(first.StoreId, far.StoreId);
        Assert.Equal("EE", first.CountryCode);
        Assert.Equal("Tallinn", first.City);
    }

    [Fact]
    public async Task GetNearby_WithARadius_ReturnsStoresWithinItNearestFirst()
    {
        await AddStore(latitude: 59.4378, name: "89 m");
        await AddStore(latitude: 59.4375, name: "55 m");
        await AddStore(latitude: 59.4380, name: "111 m");

        var result = await Sut().GetNearby(new NearbyStoreQueryModel { Latitude = 59.4370, Longitude = 24.7536, RadiusMetres = 100 });

        Assert.Equal(["55 m", "89 m"], result.Items.Select(x => x.Name));
        Assert.InRange(result.Items.First().DistanceMetres, 50, 60);
    }

    [Fact]
    public async Task GetNearby_NoRadius_LooksOneKilometre()
    {
        await AddStore(latitude: 59.4450, name: "890 m");
        await AddStore(latitude: 59.4470, name: "1.1 km");

        var result = await Sut().GetNearby(new NearbyStoreQueryModel { Latitude = 59.4370, Longitude = 24.7536 });

        Assert.Equal(["890 m"], result.Items.Select(x => x.Name));
    }

    [Fact]
    public async Task GetNearby_MoreStoresThanFit_KeepsTheNearest()
    {
        for (var i = 60; i > 0; i--)
        {
            await AddStore(latitude: 59.4370 + (i * 0.0005), name: $"store {i:00}");
        }

        var result = await Sut().GetNearby(new NearbyStoreQueryModel { Latitude = 59.4370, Longitude = 24.7536, RadiusMetres = 5000 });

        Assert.Equal(StoreService.NearbyMaxItems, result.Items.Count);
        Assert.Equal("store 01", result.Items[0].Name);
        Assert.Equal("store 50", result.Items[^1].Name);
    }

    [Fact]
    public async Task GetNearby_MostScannedFirst_RanksByScansThenDistance()
    {
        await AddStore(latitude: 59.4375, name: "near, none");
        await SetScanCount(await AddStore(latitude: 59.4380, name: "far, busy"), 5);
        await SetScanCount(await AddStore(latitude: 59.4390, name: "farther, busy"), 5);
        await SetScanCount(await AddStore(latitude: 59.4600, name: "outside"), 100);

        var result = await Sut().GetNearby(new NearbyStoreQueryModel { Latitude = 59.4370, Longitude = 24.7536, MostScannedFirst = true });

        Assert.Equal(["far, busy", "farther, busy", "near, none"], result.Items.Select(x => x.Name));
    }

    [Fact]
    public async Task RefreshScanCounts_CountsEveryScanButRejected_AndDropsGoneOnes()
    {
        var busy = await AddStore(name: "busy");
        var gone = await AddStore(name: "gone");
        await SetScanCount(gone, 4);
        var context = NewContext();
        foreach (var status in new[] { CaptureStatusConstants.Accepted, CaptureStatusConstants.Pending, CaptureStatusConstants.Rejected })
        {
            context.Capture.Add(new DbEntity.Capture { StoreId = busy, ContributorId = Guid.NewGuid(), Status = status, ClientCaptureId = Guid.NewGuid() });
        }

        await context.SaveChangesAsync();

        var changed = await new StoreScanCountService(Configuration()).Refresh();

        Assert.Equal(2, changed);
        var counts = await NewContext().Store.ToDictionaryAsync(x => x.Name, x => x.ScanCount);
        Assert.Equal(2, counts["busy"]);
        Assert.Equal(0, counts["gone"]);
    }

    private async Task SetScanCount(Guid storeId, int count)
    {
        var context = NewContext();
        (await context.Store.SingleAsync(x => x.Id == storeId)).ScanCount = count;
        await context.SaveChangesAsync();
    }

    [Fact]
    public async Task GetNearby_Search_FindsByPartOfTheNameWithinTheRadius()
    {
        await AddStore(latitude: 59.4375, name: "Selver");
        await AddStore(latitude: 59.4440, name: "Corner TEST shop");

        var result = await Sut().GetNearby(new NearbyStoreQueryModel { Latitude = 59.4370, Longitude = 24.7536, Search = " test " });

        Assert.Equal(["Corner TEST shop"], result.Items.Select(x => x.Name));
    }

    [Theory]
    [InlineData("walmart, cairo, ga", 1)]
    [InlineData("WALMART, Cairo, Georgia", 1)]
    [InlineData("walmart, cairo", 2)]
    [InlineData("walmart", 3)]
    [InlineData("walmart, cairo, ga, us", 1)]
    [InlineData("walmart, cairo, ga, ee", 0)]
    [InlineData("walmart, cairo, il", 1)]
    [InlineData("tesco, london, gb", 1)]
    [InlineData("walmart, nowhere, ga", 0)]
    public async Task GetNearby_Anywhere_MatchesNameCityAndState(string search, int expected)
    {
        await AddStore(countryCode: "US", city: "Cairo", state: "Georgia", latitude: 30.8, longitude: -84.2, name: "Walmart Supercenter");
        await AddStore(countryCode: "US", city: "Cairo", state: "Illinois", latitude: 37.0, longitude: -89.2, name: "Walmart");
        await AddStore(countryCode: "US", city: "Thomasville", state: "Georgia", latitude: 30.8, longitude: -83.9, name: "Walmart");
        await AddStore(countryCode: "GB", city: "London", latitude: 51.5, longitude: -0.1, name: "Tesco Express");

        var result = await Sut().GetNearby(new NearbyStoreQueryModel { Anywhere = true, Search = search });

        Assert.Equal(expected, result.Items.Count);
    }

    [Fact]
    public async Task GetNearby_Anywhere_IgnoresThePosition()
    {
        await AddStore(countryCode: "US", city: "Cairo", state: "Georgia", name: "Walmart");

        var result = await Sut().GetNearby(new NearbyStoreQueryModel { Anywhere = true, Latitude = 59.4370, Longitude = 24.7536, RadiusMetres = 100, Search = "walmart, cairo, ga" });

        Assert.Equal("Cairo", Assert.Single(result.Items).City);
    }

    [Fact]
    public async Task GetNearby_AnywhereWithoutSearch_IsRejected()
    {
        await Assert.ThrowsAnyAsync<Exception>(() => Sut().GetNearby(new NearbyStoreQueryModel { Anywhere = true }));
    }

    [Fact]
    public async Task GetNearby_NoPositionAndNotAnywhere_IsRejected()
    {
        await Assert.ThrowsAnyAsync<Exception>(() => Sut().GetNearby(new NearbyStoreQueryModel { Search = "walmart" }));
    }

    [Fact]
    public async Task GetNearby_AcrossTheAntimeridian_FindsTheStore()
    {
        await AddStore(latitude: -16.5, longitude: -179.9997, name: "other side");

        var result = await Sut().GetNearby(new NearbyStoreQueryModel { Latitude = -16.5, Longitude = 179.9997 });

        Assert.Single(result.Items);
    }

    [Fact]
    public async Task Create_UnknownCountry_IsRefused()
    {
        User.UserId = await AddContributor();
        var model = Model("TEST", 59.4370);
        model.CountryCode = "XQ";

        await Assert.ThrowsAsync<RequestValidationException>(() => Sut().Create(model));
    }
}

public class ProductServiceTests : TestBase
{
    private ProductService Sut() => new(Configuration());

    private async Task<Guid> AddProduct(string name = "EGGS", string gtin = "04740489001544")
    {
        var context = NewContext();
        var product = new DbEntity.Product { Gtin = gtin, NameRaw = name, NameEn = "Free-range eggs", NameLanguage = "et", Quantity = 6, Unit = UnitConstants.Piece };
        context.Product.Add(product);
        await context.SaveChangesAsync();
        return product.Id;
    }

    private async Task Observe(Guid productId, Guid storeId, decimal price, int month, PriceTypeConstants type = PriceTypeConstants.Regular, string currency = "EUR")
    {
        var context = NewContext();
        context.PriceObservation.Add(new DbEntity.PriceObservation
        {
            CaptureId = Guid.NewGuid(),
            ProductId = productId,
            StoreId = storeId,
            ContributorId = Guid.NewGuid(),
            ObservedAt = new DateTime(2026, month, 10, 9, 0, 0, DateTimeKind.Utc),
            Price = price,
            CurrencyCode = currency,
            PriceType = type,
            Quantity = 6,
            Unit = UnitConstants.Piece,
        });
        await context.SaveChangesAsync();
    }

    [Fact]
    public async Task GetPriceTrend_UsesRegularPricesAndKeepsCountriesAndCurrenciesApart()
    {
        var productId = await AddProduct();
        var estonia = await AddStore();
        var sweden = await AddStore("SE", "Stockholm", 59.33, 18.06);
        await Observe(productId, estonia, 2.40m, 11);
        await Observe(productId, estonia, 3.00m, 11);
        await Observe(productId, estonia, 9.00m, 11);
        await Observe(productId, estonia, 0.60m, 11, PriceTypeConstants.Promotion);
        await Observe(productId, sweden, 30.00m, 11, currency: "SEK");
        await Observe(productId, estonia, 3.60m, 12);

        var all = (await Sut().GetPriceTrend(productId, new PriceTrendQueryModel())).Items.ToList();
        var filtered = (await Sut().GetPriceTrend(productId, new PriceTrendQueryModel { CountryCode = "se" })).Items.ToList();

        Assert.Equal(3, all.Count);
        var november = all[0];
        Assert.Equal((new LocalDate(2026, 11, 1), "EE", "EUR", UnitConstants.Piece, 0.5m, 3), (november.Month, november.CountryCode, november.CurrencyCode, november.Unit, november.MedianUnitPrice, november.ObservationCount));
        Assert.Equal(5m, Assert.Single(filtered).MedianUnitPrice);
    }

    [Fact]
    public async Task GetPriceSummary_GivesCurrentPriceRangeAndAreasPerCountry()
    {
        var productId = await AddProduct();
        var north = await AddStore();
        var sweden = await AddStore("SE", "Stockholm", 59.33, 18.06);
        await Observe(productId, north, 1.00m, 6);
        await Observe(productId, north, 2.40m, 11);
        await Observe(productId, north, 3.00m, 12);
        await Observe(productId, sweden, 30.00m, 12, currency: "SEK");

        var items = (await Sut().GetPriceSummary(productId)).Items.ToList();

        Assert.Equal(["EE", "SE"], items.Select(x => x.CountryCode));
        var estonia = items[0];
        // June is more than 180 days before December, so it is history, not the current price.
        Assert.Equal((2, 0.4m, 0.5m, 0.45m), (estonia.ObservationCount, estonia.LowestUnitPrice, estonia.HighestUnitPrice, estonia.MedianUnitPrice));
        Assert.Equal(1, items[1].ObservationCount);
        // The shelf price is what was paid for the pack, not per unit.
        Assert.Equal((2.40m, 3.00m, 2.70m, 3.00m), (estonia.LowestPrice, estonia.HighestPrice, estonia.MedianPrice, estonia.LatestPrice));
    }

    [Fact]
    public async Task GetPriceSummary_UnknownProduct_IsNotFound()
        => await Assert.ThrowsAsync<EntityNotFoundException>(() => Sut().GetPriceSummary(Guid.NewGuid()));

    [Fact]
    public async Task Get_SearchAndLookup_FindTheProduct()
    {
        await AddProduct();
        await AddProduct("MUSTARD", "00000050457403");

        var page = await Sut().Get(new ProductListQueryModel { Search = "egg" });
        var everything = await Sut().Get(new ProductListQueryModel());

        Assert.Equal("EGGS", page.Items.First().Name);
        Assert.Equal(["EGGS", "MUSTARD"], everything.Items.Select(x => x.Name));
        var found = await Sut().Get("50457403", null);
        Assert.False(found.InError);
        Assert.Null(found.ErrorMessage);
        Assert.Equal("MUSTARD", found.Item!.Name);
    }

    [Theory]
    [InlineData("00000000", false)]
    [InlineData("not-a-barcode", false)]
    [InlineData("555012", true)]
    public async Task Get_UnknownCode_IsInErrorWithNoItem(string code, bool unknownStore)
    {
        await AddProduct();

        var result = await Sut().Get(code, unknownStore ? Guid.NewGuid() : null);

        Assert.True(result.InError);
        Assert.Null(result.Item);
        Assert.False(string.IsNullOrWhiteSpace(result.ErrorMessage));
    }

    [Fact]
    public async Task GetPriceTrend_UnknownProduct_IsNotFound()
        => await Assert.ThrowsAsync<EntityNotFoundException>(() => Sut().GetPriceTrend(Guid.NewGuid(), new PriceTrendQueryModel()));
}
