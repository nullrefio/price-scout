namespace Nullref.Inflation.RestApi.Tests.Controllers;

public class CatalogControllerIT : IDisposable
{
    private readonly CustomWebApplicationFactory _factory = new();

    [Theory]
    [InlineData("api/v1/catalog/product")]
    [InlineData("api/v1/catalog/shelf-code")]
    public async Task Get_NoToken_Returns401(string path)
    {
        var response = await _factory.CreateClient().GetAsync(path);

        Assert.Equal(HttpStatusCode.Unauthorized, response.StatusCode);
    }

    [Theory]
    [InlineData("api/v1/catalog/product?limit=0", "limit")]
    [InlineData("api/v1/catalog/shelf-code?limit=5001", "limit")]
    [InlineData("api/v1/catalog/product?after=not-a-cursor", "after")]
    public async Task Get_BadQuery_Returns422NamingIt(string path, string key)
    {
        var client = await _factory.SignedIn();

        var body = await (await client.GetAsync(path)).Json(HttpStatusCode.UnprocessableEntity);

        Assert.Contains(key, body.ToString(), StringComparison.OrdinalIgnoreCase);
    }

    [Fact]
    public async Task Flow_ShelfCodeCaptureThenLookupAndCatalog()
    {
        var client = await _factory.SignedIn();
        var store = await (await client.PostAsJsonAsync("api/v1/store", new { name = "TEST Prisma", chain = "Prisma", latitude = 59.437, longitude = 24.7536, countryCode = "EE", city = "Tallinn" })).Json(HttpStatusCode.Created);
        var storeId = store.GetProperty("storeId").GetGuid();
        Assert.Equal("chain:EE:PRISMA", store.GetProperty("shelfCodeScope").GetString());

        var form = ApiClientExtensions.Form(storeId, null, ("scannedBarcode", "555012"), ("productBarcode", "4740489001544"), ("price", "2.60"), ("currencyCode", "EUR"), ("name", "TEST eggs"), ("quantity", "6"), ("unit", "Piece"));
        var created = await (await client.PostAsync("api/v1/capture", form)).Json(HttpStatusCode.Created);
        Assert.Equal("4740489001544", created.GetProperty("productBarcode").GetString());
        await _factory.ProcessPending();

        var capture = await (await client.GetAsync($"api/v1/capture/{created.GetProperty("captureId").GetGuid()}")).Json(HttpStatusCode.OK);
        Assert.Equal("Accepted", capture.GetProperty("status").GetString());
        var lookup = await (await client.GetAsync($"api/v1/product/lookup/555012?storeId={storeId}")).Json(HttpStatusCode.OK);
        Assert.False(lookup.GetProperty("inError").GetBoolean());
        Assert.Equal(capture.GetProperty("productId").GetGuid(), lookup.GetProperty("item").GetProperty("productId").GetGuid());
        var unscoped = await (await client.GetAsync("api/v1/product/lookup/555012")).Json(HttpStatusCode.OK);
        Assert.True(unscoped.GetProperty("inError").GetBoolean());
        Assert.Equal(JsonValueKind.Null, unscoped.GetProperty("item").ValueKind);

        // Rows saved this moment are inside the settle window.
        var catalog = await (await client.GetAsync("api/v1/catalog/shelf-code?limit=10")).Json(HttpStatusCode.OK);
        Assert.Empty(catalog.GetProperty("items").EnumerateArray());
        Assert.False(catalog.GetProperty("hasMore").GetBoolean());
        Assert.Equal(JsonValueKind.Null, catalog.GetProperty("cursor").ValueKind);
    }

    public void Dispose()
    {
        _factory.Dispose();
        GC.SuppressFinalize(this);
    }
}
