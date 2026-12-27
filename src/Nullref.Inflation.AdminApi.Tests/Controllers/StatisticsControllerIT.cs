using Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Utilities;

namespace Nullref.Inflation.AdminApi.Tests.Controllers;

public class StatisticsControllerIT : IDisposable
{
    private static readonly string[] s_urls =
    [
        "api/v1/statistics/summary",
        "api/v1/statistics/activity?days=7",
        "api/v1/statistics/breakdown?days=30",
        "api/v1/statistics/pipeline",
        "api/v1/statistics/catalog",
        "api/v1/statistics/ai?days=7",
        "api/v1/statistics/captures",
        "api/v1/statistics/session?days=7",
        "api/v1/statistics/product?search=x",
    ];

    private readonly AdminApiFactory _factory = new();

    [Fact]
    public async Task Get_WithoutAToken_Returns401()
    {
        var client = _factory.CreateClient();

        foreach (var url in s_urls)
        {
            Assert.Equal(HttpStatusCode.Unauthorized, (await client.GetAsync(url)).StatusCode);
        }
    }

    /// <summary>A mobile token is refused even in the worst case, where someone configured both hosts with one signing key.</summary>
    [Fact]
    public async Task Get_WithAMobileToken_Returns401()
    {
        var mobile = new JwtSettings { Issuer = "Nullref.Inflation", Audience = "Nullref.Inflation.Mobile", SigningKey = AdminApiFactory.SigningKey };
        var client = _factory.CreateClient();
        client.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", mobile.CreateToken(Guid.NewGuid(), DateTime.UtcNow.AddHours(1)));

        foreach (var url in s_urls)
        {
            Assert.Equal(HttpStatusCode.Unauthorized, (await client.GetAsync(url)).StatusCode);
        }
    }

    [Fact]
    public async Task Get_WithAnAdminToken_Returns200()
    {
        var client = await _factory.SignedIn();

        foreach (var url in s_urls)
        {
            await (await client.GetAsync(url)).Json(HttpStatusCode.OK);
        }
    }

    [Fact]
    public async Task GetSummary_DaysOutOfRange_Returns422()
    {
        var client = await _factory.SignedIn();

        var response = await client.GetAsync("api/v1/statistics/summary?days=0");

        Assert.Equal(HttpStatusCode.UnprocessableEntity, response.StatusCode);
    }

    [Fact]
    public async Task GetPriceTrend_UnknownProduct_Returns404()
    {
        var client = await _factory.SignedIn();

        var response = await client.GetAsync($"api/v1/statistics/product/{Guid.NewGuid()}/price-trend");

        Assert.Equal(HttpStatusCode.NotFound, response.StatusCode);
    }

    public void Dispose()
    {
        _factory.Dispose();
        GC.SuppressFinalize(this);
    }
}
