using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Mvc.Testing;

namespace Nullref.Inflation.AdminApi.Tests.Controllers;

public class FailureControllerIT : IDisposable
{
    private static readonly string[] s_urls =
    [
        "api/v1/failure",
        "api/v1/failure/00000000-0000-0000-0000-000000000001",
        "api/v1/failure/00000000-0000-0000-0000-000000000001/photo",
    ];

    private readonly string _folder = Path.Combine(Path.GetTempPath(), "failure-it-" + Guid.NewGuid().ToString("N"));
    private readonly AdminApiFactory _factory = new();

    private WebApplicationFactory<Program> WithPhotos() => _factory.WithWebHostBuilder(x => x.UseSetting("PhotoStorage:RootPath", _folder));

    [Fact]
    public async Task EveryRoute_WithoutAToken_Returns401()
    {
        var client = _factory.CreateClient();

        foreach (var url in s_urls)
        {
            Assert.Equal(HttpStatusCode.Unauthorized, (await client.GetAsync(url)).StatusCode);
        }

        Assert.Equal(HttpStatusCode.Unauthorized, (await client.PostAsync("api/v1/failure/00000000-0000-0000-0000-000000000001/retry", null)).StatusCode);
    }

    [Fact]
    public async Task PhotoAndRetry_WithAToken_ServeTheKeptPhotoAndQueueTheCapture()
    {
        var factory = WithPhotos();
        Directory.CreateDirectory(_folder);
        var jpeg = new byte[] { 0xFF, 0xD8, 0xFF, 0xD9 };
        await File.WriteAllBytesAsync(Path.Combine(_folder, "kept.jpg"), jpeg);
        Guid id;
        using (var scope = factory.Services.CreateScope())
        {
            var context = scope.ServiceProvider.GetRequiredService<DataContext>();
            var contributor = new DbEntity.Contributor(Guid.NewGuid()) { SecretHash = "hash" };
            var store = new DbEntity.Store { Name = "S", CountryCode = "EE", City = "Tallinn", Latitude = 59, Longitude = 24 };
            context.Contributor.Add(contributor);
            context.Store.Add(store);
            await context.SaveChangesAsync();
            var capture = new DbEntity.Capture { ContributorId = contributor.Id, ClientCaptureId = Guid.NewGuid(), StoreId = store.Id, Status = CaptureStatusConstants.NeedsReview, ErrorReasons = ["Bad."], ReviewReasons = ["Bad."], PhotoPath = "kept.jpg" };
            context.Capture.Add(capture);
            await context.SaveChangesAsync();
            id = capture.Id;
        }

        var client = factory.CreateClient();
        var token = await (await client.PostAsJsonAsync("api/v1/auth/token", new { password = AdminApiFactory.Password })).Json(HttpStatusCode.Created);
        client.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", token.GetProperty("token").GetString());

        var photo = await client.GetAsync($"api/v1/failure/{id}/photo");
        Assert.Equal(HttpStatusCode.OK, photo.StatusCode);
        Assert.Equal("image/jpeg", photo.Content.Headers.ContentType?.MediaType);
        Assert.Equal(jpeg, await photo.Content.ReadAsByteArrayAsync());
        Assert.Null(photo.Content.Headers.ContentDisposition?.FileName);

        var download = await client.GetAsync($"api/v1/failure/{id}/photo?download=true");
        Assert.Contains("capture-", download.Content.Headers.ContentDisposition?.FileName);

        var list = await (await client.GetAsync("api/v1/failure")).Json(HttpStatusCode.OK);
        Assert.Equal(1, list.GetProperty("items").GetArrayLength());

        Assert.Equal(HttpStatusCode.NoContent, (await client.PostAsync($"api/v1/failure/{id}/retry", null)).StatusCode);
        Assert.Equal(HttpStatusCode.Conflict, (await client.PostAsync($"api/v1/failure/{id}/retry", null)).StatusCode);
        Assert.Equal(HttpStatusCode.NotFound, (await client.GetAsync($"api/v1/failure/{Guid.NewGuid()}/photo")).StatusCode);
    }

    public void Dispose()
    {
        _factory.Dispose();
        if (Directory.Exists(_folder))
        {
            Directory.Delete(_folder, true);
        }

        GC.SuppressFinalize(this);
    }
}
