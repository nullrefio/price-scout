using Nullref.Inflation.DataStorage;

namespace Nullref.Inflation.RestApi.Tests.Controllers;

public class AuthControllerIT : IDisposable
{
    private readonly CustomWebApplicationFactory _factory = new();

    [Theory]
    [InlineData(true, HttpStatusCode.Forbidden)]
    [InlineData(false, HttpStatusCode.Unauthorized)]
    public async Task Read_WithATokenOfABlockedOrRemovedDevice_IsRefused(bool blocked, HttpStatusCode expected)
    {
        var client = await _factory.SignedIn();
        using (var scope = _factory.Services.CreateScope())
        {
            var context = scope.ServiceProvider.GetRequiredService<DataContext>();
            var device = await context.Contributor.SingleAsync();
            if (blocked)
            {
                device.IsBlocked = true;
            }
            else
            {
                context.Contributor.Remove(device);
            }

            await context.SaveChangesAsync();
        }

        var response = await client.GetAsync("api/v1/catalog/product");

        Assert.Equal(expected, response.StatusCode);
    }

    [Fact]
    public async Task CreateDeviceToken_WrongSecret_Returns401()
    {
        var client = _factory.CreateClient();
        var deviceId = Guid.NewGuid();
        var first = await (await client.PostAsJsonAsync("api/v1/auth/device", new { deviceId, deviceSecret = ApiClientExtensions.Secret })).Json(HttpStatusCode.Created);

        var wrong = await client.PostAsJsonAsync("api/v1/auth/device", new { deviceId, deviceSecret = "a-different-secret-value" });

        Assert.Equal(deviceId, first.GetProperty("contributorId").GetGuid());
        Assert.Matches(@"^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d$", first.GetProperty("expiresAt").GetString()!);
        Assert.Equal(HttpStatusCode.Unauthorized, wrong.StatusCode);
    }

    [Fact]
    public async Task CreateDeviceToken_MissingFields_Returns422WithCamelCaseKeys()
    {
        var response = await _factory.CreateClient().PostAsJsonAsync("api/v1/auth/device", new { deviceSecret = "short" });

        var errors = (await response.Json(HttpStatusCode.UnprocessableEntity)).GetProperty("errors");
        Assert.True(errors.TryGetProperty("deviceSecret", out _), errors.ToString());
    }

    [Fact]
    public async Task CreateDeviceToken_EmptyDeviceId_Returns422()
    {
        var response = await _factory.CreateClient().PostAsJsonAsync("api/v1/auth/device", new { deviceId = Guid.Empty, deviceSecret = ApiClientExtensions.Secret });

        var errors = (await response.Json(HttpStatusCode.UnprocessableEntity)).GetProperty("errors");
        Assert.True(errors.TryGetProperty("deviceId", out _), errors.ToString());
    }

    public void Dispose()
    {
        _factory.Dispose();
        GC.SuppressFinalize(this);
    }
}
