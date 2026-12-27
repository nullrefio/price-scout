using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Mvc.Testing;
using Microsoft.AspNetCore.TestHost;
using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.Extensions.DependencyInjection.Extensions;

namespace Nullref.Inflation.AdminApi.Tests;

/// <summary>The admin API over an in-memory database.</summary>
public class AdminApiFactory : WebApplicationFactory<Program>
{
    public const string Password = "test-admin-password";

    public static readonly string SigningKey = new('a', 48);

    private readonly string _database = Guid.NewGuid().ToString();

    protected override void ConfigureWebHost(IWebHostBuilder builder)
    {
        builder.UseEnvironment("Development");
        builder.UseSetting("ConnectionStrings:Default", "Host=unused");
        builder.UseSetting("Jwt:SigningKey", SigningKey);
        builder.UseSetting("Admin:Password", Password);
        builder.UseSetting("RateLimiting:PermitLimit", "100000");
        builder.UseSetting("RateLimiting:CredentialPermitLimit", "100000");
        builder.UseSetting("RateLimiting:SignInPerHourLimit", "100000");
        builder.ConfigureTestServices(services =>
        {
            services.RemoveAll<IDbContextOptionsConfiguration<DataContext>>();
            services.RemoveAll<DbContextOptions<DataContext>>();
            services.AddDbContext<DataContext>(options => options.UseInMemoryDatabase(_database));
        });
    }

    public async Task<HttpClient> SignedIn()
    {
        var client = CreateClient();
        var response = await client.PostAsJsonAsync("api/v1/auth/token", new { password = Password });
        var body = await response.Json(HttpStatusCode.Created);
        client.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", body.GetProperty("token").GetString());
        return client;
    }
}

internal static class ResponseExtensions
{
    public static async Task<JsonElement> Json(this HttpResponseMessage response, HttpStatusCode expected)
    {
        var text = await response.Content.ReadAsStringAsync();
        Assert.True(response.StatusCode == expected, $"Expected {(int)expected}, got {(int)response.StatusCode}: {text}");
        return JsonDocument.Parse(text).RootElement.Clone();
    }
}
