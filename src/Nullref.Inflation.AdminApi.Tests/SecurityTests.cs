using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Routing;
using Microsoft.IdentityModel.Tokens;

namespace Nullref.Inflation.AdminApi.Tests;

/// <summary>What must stay true before the host faces the internet: nothing answers without an admin token, apart from sign-in and the health checks.</summary>
public class SecurityTests : IDisposable
{
    private const string TokenUrl = "api/v1/auth/token";

    private static readonly string[] s_anonymousPaths = ["/api/v{version:apiVersion}/auth/token", "/health/live", "/health/ready"];

    private readonly AdminApiFactory _factory = new();

    /// <summary>Walks every route the host maps, so that a controller or minimal endpoint added later cannot slip through open.</summary>
    [Fact]
    public void EveryEndpoint_RequiresAuthorization_ExceptSignInAndHealth()
    {
        var endpoints = _factory.Services.GetRequiredService<EndpointDataSource>().Endpoints.OfType<RouteEndpoint>().ToList();
        Assert.NotEmpty(endpoints);

        var open = endpoints
            .Where(x => x.Metadata.GetMetadata<IAllowAnonymous>() is not null || x.Metadata.GetMetadata<IAuthorizeData>() is null)
            .Select(x => "/" + x.RoutePattern.RawText!.TrimStart('/'))
            .Order()
            .ToList();

        Assert.Equal(s_anonymousPaths.Order(), open);
    }

    [Theory]
    [InlineData("/api/swagger/v1/swagger.json")]
    [InlineData("/api/swagger/index.html")]
    [InlineData("/swagger/v1/swagger.json")]
    public async Task Swagger_InProduction_IsNotServed(string path)
    {
        // The Debug build also reads the PC's appsettings.development.json, whose dashboard origins are http, so they are replaced.
        using var production = _factory.WithWebHostBuilder(x => x.UseEnvironment("Production")
            .UseSetting("Cors:Origins:0", "https://admin.example").UseSetting("Cors:Origins:1", "https://admin.example"));

        var response = await production.CreateClient().GetAsync(path);

        Assert.Equal(HttpStatusCode.NotFound, response.StatusCode);
    }

    [Fact]
    public async Task Answers_CarryTheSecurityHeaders()
    {
        var response = await _factory.CreateClient().GetAsync("api/v1/statistics/summary");

        Assert.Equal(HttpStatusCode.Unauthorized, response.StatusCode);
        Assert.Equal("no-store", response.Headers.CacheControl?.ToString());
        Assert.Contains("frame-ancestors 'none'", response.Headers.GetValues("Content-Security-Policy").Single());
        Assert.Equal("nosniff", response.Headers.GetValues("X-Content-Type-Options").Single());
    }

    [Fact]
    public async Task CreateToken_ManyAttemptsInTheHour_AreRefusedWhateverTheAddress()
    {
        using var factory = _factory.WithWebHostBuilder(x => x.UseSetting("RateLimiting:SignInPerHourLimit", "2"));
        var client = factory.CreateClient();

        var statuses = new List<HttpStatusCode>();
        for (var i = 0; i < 3; i++)
        {
            statuses.Add((await client.PostAsJsonAsync(TokenUrl, new { password = "not-the-password" })).StatusCode);
        }

        Assert.Equal([HttpStatusCode.Unauthorized, HttpStatusCode.Unauthorized, HttpStatusCode.TooManyRequests], statuses);
    }

    [Fact]
    public async Task Get_WithATokenSignedByAnotherKey_Returns401()
    {
        var token = Sign(new string('b', 48), SecurityAlgorithms.HmacSha256, DateTime.UtcNow.AddHours(1));

        Assert.Equal(HttpStatusCode.Unauthorized, await Get(token));
    }

    [Fact]
    public async Task Get_WithAnExpiredToken_Returns401()
    {
        var token = Sign(AdminApiFactory.SigningKey, SecurityAlgorithms.HmacSha256, DateTime.UtcNow.AddHours(-2), notBefore: DateTime.UtcNow.AddHours(-3));

        Assert.Equal(HttpStatusCode.Unauthorized, await Get(token));
    }

    /// <summary>The right key and claims, but a weaker algorithm than the host signs with.</summary>
    [Fact]
    public async Task Get_WithAnotherAlgorithm_Returns401()
    {
        var token = Sign(AdminApiFactory.SigningKey, SecurityAlgorithms.HmacSha384, DateTime.UtcNow.AddHours(1));

        Assert.Equal(HttpStatusCode.Unauthorized, await Get(token));
    }

    [Fact]
    public async Task Get_WithAnUnsignedToken_Returns401()
    {
        var unsigned = new JwtSecurityTokenHandler().WriteToken(new JwtSecurityToken("Nullref.Inflation.Admin", "Nullref.Inflation.Admin", [new Claim(ClaimTypes.Role, "admin")], expires: DateTime.UtcNow.AddHours(1)));

        Assert.Equal(HttpStatusCode.Unauthorized, await Get(unsigned));
    }

    [Fact]
    public async Task Get_WithAValidTokenWithoutTheAdminRole_Returns403()
    {
        var token = Sign(AdminApiFactory.SigningKey, SecurityAlgorithms.HmacSha256, DateTime.UtcNow.AddHours(1), role: "user");

        Assert.Equal(HttpStatusCode.Forbidden, await Get(token));
    }

    [Fact]
    public void Startup_WithAWildcardCorsOrigin_Refuses()
    {
        using var factory = _factory.WithWebHostBuilder(x => x.UseSetting("Cors:Origins:0", "*"));

        Assert.ThrowsAny<Exception>(() => factory.CreateClient());
    }

    [Fact]
    public void Startup_InProductionWithAPlainHttpCorsOrigin_Refuses()
    {
        using var factory = _factory.WithWebHostBuilder(x => x.UseEnvironment("Production").UseSetting("Cors:Origins:0", "http://admin.example"));

        Assert.ThrowsAny<Exception>(() => factory.CreateClient());
    }

    private async Task<HttpStatusCode> Get(string token)
    {
        var client = _factory.CreateClient();
        client.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", token);
        return (await client.GetAsync("api/v1/statistics/summary")).StatusCode;
    }

    private static string Sign(string key, string algorithm, DateTime expires, DateTime? notBefore = null, string role = "admin")
    {
        var credentials = new SigningCredentials(new SymmetricSecurityKey(Encoding.UTF8.GetBytes(key)), algorithm);
        var token = new JwtSecurityToken("Nullref.Inflation.Admin", "Nullref.Inflation.Admin", [new Claim(ClaimTypes.Role, role)], notBefore, expires, credentials);
        return new JwtSecurityTokenHandler().WriteToken(token);
    }

    public void Dispose()
    {
        _factory.Dispose();
        GC.SuppressFinalize(this);
    }
}
