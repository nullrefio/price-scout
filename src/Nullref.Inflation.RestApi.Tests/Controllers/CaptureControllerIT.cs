using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;
using Nullref.Inflation.DataStorage.Services.Core.Tests;

namespace Nullref.Inflation.RestApi.Tests.Controllers;

public class CaptureControllerIT : IDisposable
{
    private readonly CustomWebApplicationFactory _factory = new();

    [Theory]
    [InlineData("GET", "api/v1/capture")]
    [InlineData("GET", "api/v1/capture/6f9619ff-8b86-4d01-b42d-00c04fc964ff")]
    [InlineData("POST", "api/v1/capture")]
    [InlineData("PUT", "api/v1/capture/6f9619ff-8b86-4d01-b42d-00c04fc964ff")]
    public async Task Request_NoToken_Returns401(string method, string path)
    {
        using var request = new HttpRequestMessage(new HttpMethod(method), path);

        var response = await _factory.CreateClient().SendAsync(request);

        Assert.Equal(HttpStatusCode.Unauthorized, response.StatusCode);
    }

    [Fact]
    public async Task Flow_EverySamplePhotoThenReviewThenTrend()
    {
        var client = await _factory.SignedIn();
        var storeId = await client.CreateStore();

        foreach (var (file, extraction) in Samples.All())
        {
            _factory.Extractor.Read(extraction);
            var photo = await File.ReadAllBytesAsync(Path.Combine(Samples.Folder, file));
            // The mustard's tag shows the shop's own number, so the product's barcode has to come from the package.
            (string, string)[] package = extraction.Gtin == "0000050457403" ? [("productBarcode", "8715700017006")] : [];
            var created = await (await client.PostAsync("api/v1/capture", ApiClientExtensions.Form(storeId, photo, package))).Json(HttpStatusCode.Created);
            Assert.Equal("Pending", created.GetProperty("status").GetString());

            await _factory.ProcessPending();

            var capture = await (await client.GetAsync($"api/v1/capture/{created.GetProperty("captureId").GetGuid()}")).Json(HttpStatusCode.OK);
            Assert.True(capture.GetProperty("status").GetString() == "Accepted", $"{file}: {capture}");
            Assert.Equal(14, capture.GetProperty("productGtin").GetString()!.Length);
        }

        // No photo outlives the processing of its capture.
        Assert.Empty(Directory.GetFiles(_factory.PhotoFolder, "*.jpg", SearchOption.AllDirectories));

        var mismatched = await (await client.PostAsync("api/v1/capture", ApiClientExtensions.Form(storeId, null, ("scannedBarcode", "4740489001544"), ("price", "2.80"), ("currencyCode", "USD"), ("observedAt", "2026-12-14T12:00:00")))).Json(HttpStatusCode.Created);
        await _factory.ProcessPending();
        var id = mismatched.GetProperty("captureId").GetGuid();
        var review = await (await client.GetAsync("api/v1/capture?status=NeedsReview&pageNumber=1&pageSize=20")).Json(HttpStatusCode.OK);
        Assert.Equal(id, Assert.Single(review.GetProperty("items").EnumerateArray().ToList()).GetProperty("captureId").GetGuid());
        Assert.Equal(1, review.GetProperty("totalPages").GetInt32());

        var fix = new { scannedBarcode = "4740489001544", price = 2.80, currencyCode = "EUR", priceType = (string?)null, name = (string?)null, brand = (string?)null, quantity = (decimal?)null, unit = (string?)null, unitPriceLabel = (decimal?)null };
        var updated = await (await client.PutAsJsonAsync($"api/v1/capture/{id}", fix)).Json(HttpStatusCode.OK);
        Assert.Equal("Pending", updated.GetProperty("status").GetString());
        await _factory.ProcessPending();
        Assert.Equal(HttpStatusCode.Conflict, (await client.PutAsJsonAsync($"api/v1/capture/{id}", fix)).StatusCode);

        var products = await (await client.GetAsync("api/v1/product?search=kanamunad&pageNumber=1&pageSize=20")).Json(HttpStatusCode.OK);
        var productId = Assert.Single(products.GetProperty("items").EnumerateArray().ToList()).GetProperty("productId").GetGuid();
        var trend = await (await client.GetAsync($"api/v1/product/{productId}/price-trend?countryCode=EE")).Json(HttpStatusCode.OK);
        var point = Assert.Single(trend.GetProperty("items").EnumerateArray().ToList());
        Assert.Equal("2026-12-01", point.GetProperty("month").GetString());
        Assert.Equal("Piece", point.GetProperty("unit").GetString());
        // The same shopper, store and day: only the later price counts.
        Assert.Equal(0.4667m, point.GetProperty("medianUnitPrice").GetDecimal());
        Assert.Equal(1, point.GetProperty("observationCount").GetInt32());
    }

    [Fact]
    public async Task CreateShelf_ReturnsItemsWithTheirCrops()
    {
        var client = await _factory.SignedIn();
        var storeId = await client.CreateStore();
        _factory.Extractor.Shelf = [new ShelfTag(new() { NameRaw = "Mayonnaise", Price = 3.99m, CurrencyCode = "USD" }, new TagBox(0, 0, 1, 1), "clear")];
        using var bitmap = new SkiaSharp.SKBitmap(200, 100);
        using var image = SkiaSharp.SKImage.FromBitmap(bitmap);
        using var data = image.Encode(SkiaSharp.SKEncodedImageFormat.Jpeg, 80);

        var form = ApiClientExtensions.Form(storeId, data.ToArray(), ("clientRequestId", Guid.NewGuid().ToString()));
        var result = await (await client.PostAsync("api/v1/capture/shelf", form)).Json(HttpStatusCode.OK);

        var item = Assert.Single(result.GetProperty("items").EnumerateArray().ToList());
        Assert.Equal("NeedsReview", item.GetProperty("capture").GetProperty("status").GetString());
        Assert.NotEmpty(item.GetProperty("tagImage").GetBytesFromBase64());
        Assert.Empty(Directory.Exists(_factory.PhotoFolder) ? Directory.GetFiles(_factory.PhotoFolder, "*.jpg", SearchOption.AllDirectories) : []);
    }

    [Theory]
    [InlineData(false, HttpStatusCode.UnprocessableEntity, "no_tags")]
    [InlineData(true, HttpStatusCode.InternalServerError, "server_error")]
    public async Task CreateShelf_Failing_AnswersWithACodeAndAReference(bool broken, HttpStatusCode status, string code)
    {
        var client = await _factory.SignedIn();
        var storeId = await client.CreateStore();
        _factory.Extractor.Shelf = broken ? [null!] : [];
        using var bitmap = new SkiaSharp.SKBitmap(200, 100);
        using var image = SkiaSharp.SKImage.FromBitmap(bitmap);
        using var data = image.Encode(SkiaSharp.SKEncodedImageFormat.Jpeg, 80);

        var form = ApiClientExtensions.Form(storeId, data.ToArray(), ("clientRequestId", Guid.NewGuid().ToString()));
        var error = await (await client.PostAsync("api/v1/capture/shelf", form)).Json(status);

        Assert.Equal(code, error.GetProperty("code").GetString());
        Assert.NotEmpty(error.GetProperty("traceId").GetString()!);
    }

    [Theory]
    [InlineData("batch", "batch")]
    [InlineData("something else", null)]
    public async Task CreateCapture_WithAPhoto_RecordsItsSizeAndHowItWasTaken(string sent, string? kept)
    {
        var client = await _factory.SignedIn();
        var storeId = await client.CreateStore();
        var photo = await File.ReadAllBytesAsync(Path.Combine(Samples.Folder, Samples.All().First().File));

        var created = await (await client.PostAsync("api/v1/capture", ApiClientExtensions.Form(storeId, photo, ("uploadMode", sent)))).Json(HttpStatusCode.Created);

        using var scope = _factory.Services.CreateScope();
        var context = scope.ServiceProvider.GetRequiredService<Nullref.Inflation.DataStorage.DataContext>();
        var capture = await context.Capture.FindAsync(created.GetProperty("captureId").GetGuid());
        Assert.Equal((photo.Length, kept), (capture!.UploadedBytes, capture.UploadMode));
        Assert.InRange(capture.StoredBytes!.Value, 1, photo.Length);
    }

    [Fact]
    public async Task Upload_MoreThanTheLimitInASecond_Returns429ForUploadsOnly()
    {
        await using var factory = new CustomWebApplicationFactory { UploadPermitLimit = 2 };
        var client = await factory.SignedIn();
        var storeId = await client.CreateStore();
        (string, string)[] Fields() => [("clientCaptureId", Guid.NewGuid().ToString()), ("scannedBarcode", "4740489001544"), ("price", "2.60"), ("currencyCode", "EUR")];

        var statuses = new List<HttpStatusCode>();
        for (var i = 0; i < 6; i++)
        {
            statuses.Add((await client.PostAsync("api/v1/capture", ApiClientExtensions.Form(storeId, null, Fields()))).StatusCode);
        }

        // The window opens with the first upload, so the first two always pass; the rest follow within a second unless the machine stalls.
        Assert.Equal([HttpStatusCode.Created, HttpStatusCode.Created], statuses.Take(2));
        Assert.Contains(HttpStatusCode.TooManyRequests, statuses);
        // Reading is not an upload.
        Assert.Equal(HttpStatusCode.OK, (await client.GetAsync("api/v1/capture?pageNumber=1&pageSize=20")).StatusCode);
    }

    [Fact]
    public async Task CreateCapture_WithAutoAcceptOff_IsRecordedOnlyOnceVerified()
    {
        await using var factory = new CustomWebApplicationFactory { AutoAccept = false };
        var client = await factory.SignedIn();
        var storeId = await client.CreateStore();
        (string, string)[] fields = [("clientCaptureId", Guid.NewGuid().ToString()), ("scannedBarcode", "4740489001544"), ("price", "2.60"), ("currencyCode", "EUR"), ("name", "Kanamunad"), ("quantity", "6"), ("unit", "Piece")];
        var created = await (await client.PostAsync("api/v1/capture", ApiClientExtensions.Form(storeId, null, fields))).Json(HttpStatusCode.Created);
        var id = created.GetProperty("captureId").GetGuid();
        await factory.ProcessPending();

        var held = await (await client.GetAsync($"api/v1/capture/{id}")).Json(HttpStatusCode.OK);
        Assert.Equal("AwaitingVerification", held.GetProperty("status").GetString());

        var verify = new { scannedBarcode = "4740489001544", price = 2.60m, currencyCode = "EUR", name = "Kanamunad", quantity = 6, unit = "Piece" };
        (await client.PutAsJsonAsync($"api/v1/capture/{id}", verify)).EnsureSuccessStatusCode();
        await factory.ProcessPending();

        var done = await (await client.GetAsync($"api/v1/capture/{id}")).Json(HttpStatusCode.OK);
        Assert.Equal("Accepted", done.GetProperty("status").GetString());
    }

    [Fact]
    public async Task DeleteCapture_WaitingForItsOwner_RemovesIt_ButNotForAnotherOrOnceRecorded()
    {
        await using var factory = new CustomWebApplicationFactory { AutoAccept = false };
        var client = await factory.SignedIn();
        var stranger = await factory.SignedIn();
        var storeId = await client.CreateStore();
        (string, string)[] fields = [("clientCaptureId", Guid.NewGuid().ToString()), ("scannedBarcode", "4740489001544"), ("price", "2.60"), ("currencyCode", "EUR"), ("name", "Kanamunad"), ("quantity", "6"), ("unit", "Piece")];
        var created = await (await client.PostAsync("api/v1/capture", ApiClientExtensions.Form(storeId, null, fields))).Json(HttpStatusCode.Created);
        var url = $"api/v1/capture/{created.GetProperty("captureId").GetGuid()}";

        // Pending: the processor may be working on it.
        Assert.Equal(HttpStatusCode.Conflict, (await client.DeleteAsync(url)).StatusCode);
        await factory.ProcessPending();
        Assert.Equal(HttpStatusCode.NotFound, (await stranger.DeleteAsync(url)).StatusCode);

        Assert.Equal(HttpStatusCode.NoContent, (await client.DeleteAsync(url)).StatusCode);

        Assert.Equal(HttpStatusCode.NotFound, (await client.GetAsync(url)).StatusCode);
        var sessions = await (await client.GetAsync("api/v1/scan-session?pageNumber=1&pageSize=20")).Json(HttpStatusCode.OK);
        Assert.Empty(sessions.GetProperty("items").EnumerateArray().ToList());

        (string, string)[] again = [("clientCaptureId", Guid.NewGuid().ToString()), .. fields[1..]];
        var second = await (await client.PostAsync("api/v1/capture", ApiClientExtensions.Form(storeId, null, again))).Json(HttpStatusCode.Created);
        var recorded = $"api/v1/capture/{second.GetProperty("captureId").GetGuid()}";
        await factory.ProcessPending();
        var verify = new { scannedBarcode = "4740489001544", price = 2.60m, currencyCode = "EUR", name = "Kanamunad", quantity = 6, unit = "Piece" };
        (await client.PutAsJsonAsync(recorded, verify)).EnsureSuccessStatusCode();
        await factory.ProcessPending();
        Assert.Equal(HttpStatusCode.Conflict, (await client.DeleteAsync(recorded)).StatusCode);
    }

    [Fact]
    public async Task CreateCapture_RepeatedClientCaptureId_ReturnsTheSameCapture()
    {
        var client = await _factory.SignedIn();
        var storeId = await client.CreateStore();
        var clientCaptureId = Guid.NewGuid().ToString();
        (string, string)[] fields = [("clientCaptureId", clientCaptureId), ("scannedBarcode", "4740489001544")];

        var first = await (await client.PostAsync("api/v1/capture", ApiClientExtensions.Form(storeId, null, fields))).Json(HttpStatusCode.Created);
        var second = await (await client.PostAsync("api/v1/capture", ApiClientExtensions.Form(storeId, null, fields))).Json(HttpStatusCode.Created);

        Assert.Equal(first.GetProperty("captureId").GetGuid(), second.GetProperty("captureId").GetGuid());
        Assert.Equal("2026-12-14T11:05:00", first.GetProperty("observedAt").GetString());
    }

    [Theory]
    [InlineData("price", "2,30", "price")]
    [InlineData("priceType", "Sale", "priceType")]
    [InlineData("unit", "99", "unit")]
    [InlineData("observedAt", "yesterday", "observedAt")]
    [InlineData("utcOffsetMinutes", "2000", "utcOffsetMinutes")]
    [InlineData("storeId", "6f9619ff-8b86-4d01-b42d-00c04fc964ff", "storeId")]
    public async Task CreateCapture_BadField_Returns422NamingIt(string field, string value, string key)
    {
        var client = await _factory.SignedIn();
        var storeId = await client.CreateStore();

        var response = await client.PostAsync("api/v1/capture", ApiClientExtensions.Form(storeId, null, ("scannedBarcode", "4740489001544"), (field, value)));

        var errors = (await response.Json(HttpStatusCode.UnprocessableEntity)).GetProperty("errors");
        Assert.True(errors.TryGetProperty(key, out _), errors.ToString());
    }

    [Fact]
    public async Task CreateCapture_NotAJpeg_Returns422()
    {
        var client = await _factory.SignedIn();
        var storeId = await client.CreateStore();

        var response = await client.PostAsync("api/v1/capture", ApiClientExtensions.Form(storeId, [1, 2, 3, 4]));

        Assert.Equal(HttpStatusCode.UnprocessableEntity, response.StatusCode);
    }

    [Fact]
    public async Task CreateCapture_PhotoOverTheLimit_Returns422()
    {
        var client = await _factory.SignedIn();
        var storeId = await client.CreateStore();
        byte[] photo = [0xFF, 0xD8, 0xFF, .. new byte[11 * 1024 * 1024]];

        var response = await client.PostAsync("api/v1/capture", ApiClientExtensions.Form(storeId, photo));

        var errors = (await response.Json(HttpStatusCode.UnprocessableEntity)).GetProperty("errors");
        Assert.True(errors.TryGetProperty("photo", out _), errors.ToString());
    }

    public void Dispose()
    {
        _factory.Dispose();
        GC.SuppressFinalize(this);
    }
}
