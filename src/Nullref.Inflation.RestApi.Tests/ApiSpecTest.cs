using Nullref.Common.SwaggerGeneration;

namespace Nullref.Inflation.RestApi.Tests;

/// <summary>Writes the committed <c>swagger.json</c> in Debug; in Release fails when the committed file is out of date.</summary>
public class ApiSpecTest : IDisposable
{
    private readonly CustomWebApplicationFactory _factory = new();

    [Fact]
    public async Task SwaggerFile_IsCurrent()
    {
        var path = Path.GetFullPath(Path.Combine(AppContext.BaseDirectory, "..", "..", "..", "..", "Nullref.Inflation.RestApi", "swagger.json"));

        var result = await new JsonGenerator().Generate(new JsonGeneratorConfiguration
        {
            Client = _factory.CreateClient(),
            SwaggerFile = path,
            SwaggerUrl = "api/swagger/v1/swagger.json",
        });

#if DEBUG
        Assert.True(File.Exists(path));
        _ = result;
#else
        Assert.False(result.WasOverwrite, "swagger.json is out of date. Run the tests in Debug and commit it.");
#endif
    }

    public void Dispose()
    {
        _factory.Dispose();
        GC.SuppressFinalize(this);
    }
}
