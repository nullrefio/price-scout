using System.Net;

namespace Nullref.Inflation.RestApi.Tests;

public class HealthIT
{
    [Theory]
    [InlineData("/health/live")]
    [InlineData("/health/ready")]
    public async Task HealthEndpoints_AnswerWithoutAToken(string path)
    {
        using var factory = new CustomWebApplicationFactory();

        var response = await factory.CreateClient().GetAsync(path);

        Assert.Equal(HttpStatusCode.OK, response.StatusCode);
    }
}
