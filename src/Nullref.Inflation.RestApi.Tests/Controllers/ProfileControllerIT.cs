namespace Nullref.Inflation.RestApi.Tests.Controllers;

public class ProfileControllerIT : IDisposable
{
    private readonly CustomWebApplicationFactory _factory = new();

    [Fact]
    public async Task Get_NoToken_Returns401()
    {
        var response = await _factory.CreateClient().GetAsync("api/v1/profile");

        Assert.Equal(HttpStatusCode.Unauthorized, response.StatusCode);
    }

    [Fact]
    public async Task Get_NewDevice_ReturnsSignUpDateAndNoCaptures()
    {
        var client = await _factory.SignedIn();

        var profile = await (await client.GetAsync("api/v1/profile")).Json(HttpStatusCode.OK);

        Assert.Equal(0, profile.GetProperty("captureCount").GetInt32());
        Assert.False(string.IsNullOrEmpty(profile.GetProperty("signedUpAt").GetString()));
    }

    [Fact]
    public async Task Delete_ThenTheOldTokenIsRefused()
    {
        var client = await _factory.SignedIn();

        var deleted = await client.DeleteAsync("api/v1/profile");

        Assert.Equal(HttpStatusCode.NoContent, deleted.StatusCode);
        Assert.Equal(HttpStatusCode.Unauthorized, (await client.GetAsync("api/v1/profile")).StatusCode);
    }

    [Fact]
    public async Task PrivacyPage_NeedsNoToken()
    {
        var response = await _factory.CreateClient().GetAsync("privacy.html");

        Assert.Equal(HttpStatusCode.OK, response.StatusCode);
        Assert.Contains("Privacy and terms", await response.Content.ReadAsStringAsync());
    }

    public void Dispose()
    {
        _factory.Dispose();
        GC.SuppressFinalize(this);
    }
}
