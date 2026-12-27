namespace Nullref.Inflation.RestApi.Tests.Controllers;

public class ScanSessionControllerIT : IDisposable
{
    private readonly CustomWebApplicationFactory _factory = new();

    [Fact]
    public async Task Get_NoToken_Returns401()
    {
        var response = await _factory.CreateClient().GetAsync("api/v1/scan-session?pageNumber=1&pageSize=20");

        Assert.Equal(HttpStatusCode.Unauthorized, response.StatusCode);
    }

    [Fact]
    public async Task Flow_TwoCapturesInAStoreAreOneSession()
    {
        var client = await _factory.SignedIn();
        var store = await (await client.PostAsJsonAsync("api/v1/store", new { name = "TEST Prisma", latitude = 59.437, longitude = 24.7536, countryCode = "EE", city = "Tallinn" })).Json(HttpStatusCode.Created);
        var storeId = store.GetProperty("storeId").GetGuid();
        foreach (var barcode in new[] { "4740489001544", "0000050457403" })
        {
            var form = ApiClientExtensions.Form(storeId, null, ("productBarcode", barcode), ("price", "2.60"), ("currencyCode", "EUR"));
            await (await client.PostAsync("api/v1/capture", form)).Json(HttpStatusCode.Created);
        }

        var page = await (await client.GetAsync("api/v1/scan-session?pageNumber=1&pageSize=20")).Json(HttpStatusCode.OK);

        var session = Assert.Single(page.GetProperty("items").EnumerateArray());
        Assert.Equal(2, session.GetProperty("scanCount").GetInt32());
        Assert.Equal("TEST Prisma", session.GetProperty("storeName").GetString());
        var profile = await (await client.GetAsync("api/v1/profile")).Json(HttpStatusCode.OK);
        Assert.Equal(1, profile.GetProperty("sessionCount").GetInt32());
    }

    public void Dispose()
    {
        _factory.Dispose();
        GC.SuppressFinalize(this);
    }
}
