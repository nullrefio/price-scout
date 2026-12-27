namespace Nullref.Inflation.RestApi.Tests;

public class VersionIT : IClassFixture<CustomWebApplicationFactory>
{
    private readonly CustomWebApplicationFactory _factory;

    public VersionIT(CustomWebApplicationFactory factory) => _factory = factory;

    [Fact]
    public async Task Version_IsAnonymousAndNamesTheBuild()
    {
        var response = await _factory.CreateClient().GetAsync("/api/v1/version");

        response.EnsureSuccessStatusCode();
        Assert.Contains("built ", await response.Content.ReadAsStringAsync());
    }
}
