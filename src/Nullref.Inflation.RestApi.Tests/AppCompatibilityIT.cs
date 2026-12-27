using System.Net;
using System.Net.Http.Json;
using System.Text.Json;
using System.Text.RegularExpressions;
using Nullref.Inflation.DataStorage;
using Nullref.Inflation.DataStorage.Services.Core.Features.Compatibility;

namespace Nullref.Inflation.RestApi.Tests;

public class AppCompatibilityIT : IDisposable
{
    private readonly CustomWebApplicationFactory _factory = new();

    private async Task Set(string key, string value)
    {
        using var scope = _factory.Services.CreateScope();
        var context = scope.ServiceProvider.GetRequiredService<DataContext>();
        context.SystemSetting.Add(new DbEntity.SystemSetting { Key = key, Value = value });
        await context.SaveChangesAsync();
    }

    /// <summary>A route that needs a token, so that "let through" shows as 401.</summary>
    private Task<HttpResponseMessage> Profile(int? level)
    {
        var request = new HttpRequestMessage(HttpMethod.Get, "/api/v1/profile");
        if (level is not null)
        {
            request.Headers.Add(ApiCompatibility.LevelHeader, level.ToString());
        }

        return _factory.CreateClient().SendAsync(request);
    }

    [Theory]
    [InlineData(1, HttpStatusCode.UpgradeRequired)]
    [InlineData(2, HttpStatusCode.Unauthorized)]
    [InlineData(3, HttpStatusCode.Unauthorized)]
    [InlineData(null, HttpStatusCode.Unauthorized)]
    public async Task OnlyAnAppBelowTheMinimum_IsTurnedAway(int? level, HttpStatusCode expected)
    {
        await Set(ApiCompatibility.Keys.MinAppApiLevel, "2");

        var response = await Profile(level);

        Assert.Equal(expected, response.StatusCode);
        if (expected == HttpStatusCode.UpgradeRequired)
        {
            var body = await response.Content.ReadFromJsonAsync<JsonElement>();
            Assert.Equal(ApiCompatibility.UpdateRequiredCode, body.GetProperty("code").GetString());
            Assert.Equal(2, body.GetProperty("minLevel").GetInt32());
        }
    }

    [Fact]
    public async Task TheCheck_IsOpenEvenToARefusedApp()
    {
        await Set(ApiCompatibility.Keys.MinAppApiLevel, "5");
        var client = _factory.CreateClient();
        client.DefaultRequestHeaders.Add(ApiCompatibility.LevelHeader, "1");
        client.DefaultRequestHeaders.Add("Authorization", "Bearer nonsense");

        var answer = await client.GetFromJsonAsync<JsonElement>("/api/v1/app/compatibility");

        Assert.Equal(5, answer.GetProperty("minLevel").GetInt32());
        Assert.Equal(ApiCompatibility.Level, answer.GetProperty("serverLevel").GetInt32());
        (await client.GetAsync("/api/v1/version")).EnsureSuccessStatusCode();
        (await client.GetAsync("/health/live")).EnsureSuccessStatusCode();
    }

    [Fact]
    public async Task WithNoSetting_NothingIsRefused()
        => Assert.Equal(HttpStatusCode.Unauthorized, (await Profile(0)).StatusCode);

    [Fact]
    public void TheAppAndTheServer_SpeakTheSameLevel()
    {
        var file = Path.GetFullPath(Path.Combine(AppContext.BaseDirectory, "..", "..", "..", "..", "Nullref.Inflation.Mobile", "lib", "api_compat.dart"));
        for (var folder = new DirectoryInfo(AppContext.BaseDirectory); !File.Exists(file) && folder is not null; folder = folder.Parent)
        {
            file = Path.Combine(folder.FullName, "Nullref.Inflation.Mobile", "lib", "api_compat.dart");
        }

        var level = Regex.Match(File.ReadAllText(file), @"const int appApiLevel = (\d+);").Groups[1].Value;

        Assert.Equal(ApiCompatibility.Level.ToString(), level);
    }

    public void Dispose()
    {
        _factory.Dispose();
        GC.SuppressFinalize(this);
    }
}
