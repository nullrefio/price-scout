namespace Nullref.Inflation.RestApi.Tests.Controllers;

public class ProductControllerIT : IDisposable
{
    private readonly CustomWebApplicationFactory _factory = new();

    [Theory]
    [InlineData("api/v1/product")]
    [InlineData("api/v1/product/lookup/4740489001544")]
    [InlineData("api/v1/product/6f9619ff-8b86-4d01-b42d-00c04fc964ff/price-trend")]
    public async Task Get_NoToken_Returns401(string path)
    {
        var response = await _factory.CreateClient().GetAsync(path);

        Assert.Equal(HttpStatusCode.Unauthorized, response.StatusCode);
    }

    [Theory]
    [InlineData("api/v1/product/6f9619ff-8b86-4d01-b42d-00c04fc964ff/price-trend")]
    public async Task Get_Unknown_Returns404(string path)
    {
        var client = await _factory.SignedIn();

        var response = await client.GetAsync(path);

        Assert.Equal(HttpStatusCode.NotFound, response.StatusCode);
    }

    [Theory]
    [InlineData("api/v1/product/lookup/4740489001544")]
    [InlineData("api/v1/product/lookup/not-a-barcode")]
    [InlineData("api/v1/product/lookup/555012?storeId=6f9619ff-8b86-4d01-b42d-00c04fc964ff")]
    public async Task GetByCode_Unknown_Returns200InErrorWithNoItem(string path)
    {
        var client = await _factory.SignedIn();

        var body = await (await client.GetAsync(path)).Json(HttpStatusCode.OK);

        Assert.True(body.GetProperty("inError").GetBoolean());
        Assert.False(string.IsNullOrWhiteSpace(body.GetProperty("errorMessage").GetString()));
        Assert.Equal(JsonValueKind.Null, body.GetProperty("item").ValueKind);
    }

    [Fact]
    public async Task Get_NoPagingParameters_Returns200()
    {
        var client = await _factory.SignedIn();

        var body = await (await client.GetAsync("api/v1/product")).Json(HttpStatusCode.OK);

        Assert.Empty(body.GetProperty("items").EnumerateArray());
    }

    public void Dispose()
    {
        _factory.Dispose();
        GC.SuppressFinalize(this);
    }
}
