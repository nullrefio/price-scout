namespace Nullref.Inflation.AdminApi.Tests.Controllers;

public class AuthControllerIT : IDisposable
{
    private const string TokenUrl = "api/v1/auth/token";

    private readonly AdminApiFactory _factory = new();

    [Fact]
    public async Task CreateToken_WrongPassword_Returns401()
    {
        var response = await _factory.CreateClient().PostAsJsonAsync(TokenUrl, new { password = "not-the-password" });

        Assert.Equal(HttpStatusCode.Unauthorized, response.StatusCode);
    }

    [Fact]
    public async Task CreateToken_NoPassword_Returns422()
    {
        var response = await _factory.CreateClient().PostAsJsonAsync(TokenUrl, new { });

        Assert.Equal(HttpStatusCode.UnprocessableEntity, response.StatusCode);
    }

    [Fact]
    public async Task CreateToken_TooManyAttempts_Returns429()
    {
        using var factory = _factory.WithWebHostBuilder(x => x.UseSetting("RateLimiting:CredentialPermitLimit", "3"));
        var client = factory.CreateClient();

        var statuses = new List<HttpStatusCode>();
        for (var i = 0; i < 4; i++)
        {
            statuses.Add((await client.PostAsJsonAsync(TokenUrl, new { password = "not-the-password" })).StatusCode);
        }

        Assert.Equal(HttpStatusCode.TooManyRequests, statuses[^1]);
    }

    [Theory]
    [InlineData("http://localhost:46213", true)]
    [InlineData("http://elsewhere.example", false)]
    public async Task CreateToken_Preflight_AllowsOnlyTheDashboardOrigin(string origin, bool allowed)
    {
        using var factory = _factory.WithWebHostBuilder(x => x.UseSetting("Cors:Origins:0", "http://localhost:46213").UseSetting("Cors:Origins:1", "http://127.0.0.1:46213"));
        var request = new HttpRequestMessage(HttpMethod.Options, TokenUrl);
        request.Headers.Add("Origin", origin);
        request.Headers.Add("Access-Control-Request-Method", "POST");

        var response = await factory.CreateClient().SendAsync(request);

        Assert.Equal(allowed, response.Headers.Contains("Access-Control-Allow-Origin"));
    }

    public void Dispose()
    {
        _factory.Dispose();
        GC.SuppressFinalize(this);
    }
}
