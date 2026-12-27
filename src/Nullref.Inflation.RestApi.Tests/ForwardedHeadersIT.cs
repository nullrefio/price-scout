namespace Nullref.Inflation.RestApi.Tests;

/// <summary>The limits count the caller's own address, which Caddy passes on in X-Forwarded-For, and not the proxy's.</summary>
public class ForwardedHeadersIT
{
    private static Task<HttpResponseMessage> Get(HttpClient client, string path, string? forwardedFor)
    {
        var request = new HttpRequestMessage(HttpMethod.Get, path);
        if (forwardedFor is not null)
        {
            request.Headers.Add("X-Forwarded-For", forwardedFor);
        }

        return client.SendAsync(request);
    }

    private static Task<HttpResponseMessage> Register(HttpClient client, Guid deviceId, string? forwardedFor)
    {
        var request = new HttpRequestMessage(HttpMethod.Post, "api/v1/auth/device") { Content = JsonContent.Create(new { deviceId, deviceSecret = ApiClientExtensions.Secret }) };
        if (forwardedFor is not null)
        {
            request.Headers.Add("X-Forwarded-For", forwardedFor);
        }

        return client.SendAsync(request);
    }

    [Fact]
    public async Task Limit_WithATrustedProxy_CountsEachForwardedAddressOnItsOwn()
    {
        await using var factory = new CustomWebApplicationFactory { ForwardedHeaders = true, PermitLimit = 2 };
        var client = factory.CreateClient();

        var first = new[] { await Get(client, "/api/v1/version", "203.0.113.5"), await Get(client, "/api/v1/version", "203.0.113.5"), await Get(client, "/api/v1/version", "203.0.113.5") };
        var other = await Get(client, "/api/v1/version", "203.0.113.6");

        Assert.Equal([HttpStatusCode.OK, HttpStatusCode.OK, HttpStatusCode.TooManyRequests], first.Select(x => x.StatusCode));
        Assert.Equal(HttpStatusCode.OK, other.StatusCode);
    }

    [Fact]
    public async Task Limit_WithoutTheSetting_CountsEverybodyTogether()
    {
        await using var factory = new CustomWebApplicationFactory { PermitLimit = 2 };
        var client = factory.CreateClient();

        var statuses = new[] { await Get(client, "/api/v1/version", "203.0.113.5"), await Get(client, "/api/v1/version", "203.0.113.6"), await Get(client, "/api/v1/version", "203.0.113.7") };

        Assert.Equal(HttpStatusCode.TooManyRequests, statuses[2].StatusCode);
    }

    [Fact]
    public async Task Limit_WhenTheCallerIsNotTheProxy_IgnoresTheHeader()
    {
        // A header sent straight to the API, from an address that is not the proxy's, cannot pick the address the limit counts.
        await using var factory = new CustomWebApplicationFactory { ForwardedHeaders = true, ProxyAddress = "198.51.100.9", PermitLimit = 2 };
        var client = factory.CreateClient();

        var statuses = new[] { await Get(client, "/api/v1/version", "203.0.113.5"), await Get(client, "/api/v1/version", "203.0.113.6"), await Get(client, "/api/v1/version", "203.0.113.7") };

        Assert.Equal(HttpStatusCode.TooManyRequests, statuses[2].StatusCode);
    }

    [Fact]
    public async Task GlobalCap_ShutsOutEverybodyAfterTheLimit_ButNeverTheHealthChecks()
    {
        await using var factory = new CustomWebApplicationFactory { ForwardedHeaders = true, GlobalPermitLimit = 3 };
        var client = factory.CreateClient();

        var statuses = new List<HttpStatusCode>();
        for (var i = 0; i < 8; i++)
        {
            // Eight different addresses: no one of them is over its own limit.
            statuses.Add((await Get(client, "/api/v1/version", $"203.0.113.{10 + i}")).StatusCode);
        }

        // The window opens with the first request, so the first three pass; the rest follow within the second unless the machine stalls.
        Assert.Equal([HttpStatusCode.OK, HttpStatusCode.OK, HttpStatusCode.OK], statuses.Take(3));
        Assert.Contains(HttpStatusCode.TooManyRequests, statuses);
        Assert.Equal(HttpStatusCode.OK, (await Get(client, "/health/live", null)).StatusCode);
        Assert.Equal(HttpStatusCode.OK, (await Get(client, "/health/ready", null)).StatusCode);
    }

    [Fact]
    public async Task Registration_FromOneAddress_AllowsOneNewDeviceAtATime()
    {
        await using var factory = new CustomWebApplicationFactory { ForwardedHeaders = true, RegistrationPermitLimit = 1 };
        var client = factory.CreateClient();
        var known = Guid.NewGuid();

        var first = await Register(client, known, "203.0.113.5");
        var second = await Register(client, Guid.NewGuid(), "203.0.113.5");
        var again = await Register(client, known, "203.0.113.5");
        var elsewhere = await Register(client, Guid.NewGuid(), "203.0.113.6");

        Assert.Equal(HttpStatusCode.Created, first.StatusCode);
        Assert.Equal(HttpStatusCode.TooManyRequests, second.StatusCode);
        Assert.Contains("registration_limited", await second.Content.ReadAsStringAsync());
        // A device the server already knows signs in again without using a permit.
        Assert.Equal(HttpStatusCode.Created, again.StatusCode);
        Assert.Equal(HttpStatusCode.Created, elsewhere.StatusCode);
    }

    [Fact]
    public async Task Registration_RecordsTheAddress_AndDeleteMyDataRemovesIt()
    {
        await using var factory = new CustomWebApplicationFactory { ForwardedHeaders = true };
        var client = factory.CreateClient();
        var deviceId = Guid.NewGuid();
        var token = (await (await Register(client, deviceId, "203.0.113.5")).Json(HttpStatusCode.Created)).GetProperty("token").GetString();

        using (var scope = factory.Services.CreateScope())
        {
            var stored = await scope.ServiceProvider.GetRequiredService<DataStorage.DataContext>().Contributor.SingleAsync();
            Assert.Equal("203.0.113.5", stored.RegistrationAddress);
        }

        var request = new HttpRequestMessage(HttpMethod.Delete, "api/v1/profile");
        request.Headers.Authorization = new AuthenticationHeaderValue("Bearer", token);
        Assert.Equal(HttpStatusCode.NoContent, (await client.SendAsync(request)).StatusCode);

        using var after = factory.Services.CreateScope();
        Assert.Empty(await after.ServiceProvider.GetRequiredService<DataStorage.DataContext>().Contributor.ToListAsync());
    }

    [Fact]
    public async Task Registration_AValueInTheBodyCannotChooseTheAddress()
    {
        await using var factory = new CustomWebApplicationFactory { ForwardedHeaders = true };
        var client = factory.CreateClient();
        var request = new HttpRequestMessage(HttpMethod.Post, "api/v1/auth/device")
        {
            Content = JsonContent.Create(new { deviceId = Guid.NewGuid(), deviceSecret = ApiClientExtensions.Secret, clientAddress = "10.9.9.9" }),
        };
        request.Headers.Add("X-Forwarded-For", "203.0.113.5");

        Assert.Equal(HttpStatusCode.Created, (await client.SendAsync(request)).StatusCode);

        using var scope = factory.Services.CreateScope();
        Assert.Equal("203.0.113.5", (await scope.ServiceProvider.GetRequiredService<DataStorage.DataContext>().Contributor.SingleAsync()).RegistrationAddress);
    }
}
