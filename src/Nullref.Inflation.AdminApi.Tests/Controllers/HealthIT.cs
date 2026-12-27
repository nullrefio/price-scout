namespace Nullref.Inflation.AdminApi.Tests.Controllers;

public class HealthIT
{
    [Theory]
    [InlineData("/health/live")]
    [InlineData("/health/ready")]
    public async Task HealthEndpoints_AnswerWithoutAToken(string path)
    {
        using var factory = new AdminApiFactory();

        var response = await factory.CreateClient().GetAsync(path);

        Assert.Equal(HttpStatusCode.OK, response.StatusCode);
    }
}
