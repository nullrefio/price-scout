namespace Nullref.Inflation.RestApi.Tests.Controllers;

public class StoreControllerIT : IDisposable
{
    private readonly CustomWebApplicationFactory _factory = new();

    [Theory]
    [InlineData("api/v1/store")]
    [InlineData("api/v1/store/nearby")]
    public async Task Post_NoToken_Returns401(string path)
    {
        var response = await _factory.CreateClient().PostAsJsonAsync(path, new { });

        Assert.Equal(HttpStatusCode.Unauthorized, response.StatusCode);
    }

    [Fact]
    public async Task CreateNearbySearch_AfterCreate_Returns201WithTheStore()
    {
        var client = await _factory.SignedIn();
        var storeId = await client.CreateStore();

        var response = await client.PostAsJsonAsync("api/v1/store/nearby", new { latitude = 59.4371, longitude = 24.7536 });

        var item = Assert.Single((await response.Json(HttpStatusCode.Created)).GetProperty("items").EnumerateArray().ToList());
        Assert.Equal(storeId, item.GetProperty("storeId").GetGuid());
        Assert.True(item.GetProperty("distanceMetres").GetDouble() < 20);
    }

    [Fact]
    public async Task CreateNearbySearch_NoPosition_Returns422()
    {
        var client = await _factory.SignedIn();

        var response = await client.PostAsJsonAsync("api/v1/store/nearby", new { });

        var errors = (await response.Json(HttpStatusCode.UnprocessableEntity)).GetProperty("errors");
        Assert.True(errors.TryGetProperty("latitude", out _), errors.ToString());
        Assert.True(errors.TryGetProperty("longitude", out _), errors.ToString());
    }

    [Theory]
    [InlineData(null, 1)]
    [InlineData(100, 0)]
    [InlineData(5000, 1)]
    public async Task CreateNearbySearch_Radius_LimitsTheStores(int? radiusMetres, int expected)
    {
        var client = await _factory.SignedIn();
        await client.CreateStore();

        // About 780 m north of the store.
        var response = await client.PostAsJsonAsync("api/v1/store/nearby", new { latitude = 59.4441, longitude = 24.7536, radiusMetres });

        Assert.Equal(expected, (await response.Json(HttpStatusCode.Created)).GetProperty("items").GetArrayLength());
    }

    [Fact]
    public async Task CreateNearbySearch_Anywhere_FindsByTextWithoutAPosition()
    {
        var client = await _factory.SignedIn();
        var storeId = await client.CreateStore();

        var found = await client.PostAsJsonAsync("api/v1/store/nearby", new { anywhere = true, search = "test st" });
        var missed = await client.PostAsJsonAsync("api/v1/store/nearby", new { anywhere = true, search = "test st, no-such-city" });

        var item = Assert.Single((await found.Json(HttpStatusCode.Created)).GetProperty("items").EnumerateArray().ToList());
        Assert.Equal(storeId, item.GetProperty("storeId").GetGuid());
        Assert.Equal(0, (await missed.Json(HttpStatusCode.Created)).GetProperty("items").GetArrayLength());
    }

    [Fact]
    public async Task CreateNearbySearch_AnywhereWithoutSearch_Returns422()
    {
        var client = await _factory.SignedIn();

        var response = await client.PostAsJsonAsync("api/v1/store/nearby", new { anywhere = true });

        var errors = (await response.Json(HttpStatusCode.UnprocessableEntity)).GetProperty("errors");
        Assert.True(errors.TryGetProperty("search", out _), errors.ToString());
    }

    [Theory]
    [InlineData(0)]
    [InlineData(50001)]
    public async Task CreateNearbySearch_RadiusOutOfRange_Returns422(int radiusMetres)
    {
        var client = await _factory.SignedIn();

        var response = await client.PostAsJsonAsync("api/v1/store/nearby", new { latitude = 59.4371, longitude = 24.7536, radiusMetres });

        var errors = (await response.Json(HttpStatusCode.UnprocessableEntity)).GetProperty("errors");
        Assert.True(errors.TryGetProperty("radiusMetres", out _), errors.ToString());
    }

    [Fact]
    public async Task CreateNearbySearch_Search_MatchesPartOfTheNameIgnoringCase()
    {
        var client = await _factory.SignedIn();
        await client.CreateStore();

        var found = await client.PostAsJsonAsync("api/v1/store/nearby", new { latitude = 59.4371, longitude = 24.7536, search = "zzz-no-such-store" });

        Assert.Equal(0, (await found.Json(HttpStatusCode.Created)).GetProperty("items").GetArrayLength());
        var matched = await client.PostAsJsonAsync("api/v1/store/nearby", new { latitude = 59.4371, longitude = 24.7536, search = "test st" });
        Assert.Equal(1, (await matched.Json(HttpStatusCode.Created)).GetProperty("items").GetArrayLength());
    }

    public void Dispose()
    {
        _factory.Dispose();
        GC.SuppressFinalize(this);
    }
}
