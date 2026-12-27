namespace Nullref.Inflation.RestApi.Tests;

internal static class ApiClientExtensions
{
    public const string Secret = "0123456789abcdef-test-secret";

    public static async Task<HttpClient> SignedIn(this CustomWebApplicationFactory factory)
    {
        var client = factory.CreateClient();
        var response = await client.PostAsJsonAsync("api/v1/auth/device", new { deviceId = Guid.NewGuid(), deviceSecret = Secret });
        var body = await response.Json(HttpStatusCode.Created);
        client.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", body.GetProperty("token").GetString());
        return client;
    }

    public static async Task<JsonElement> Json(this HttpResponseMessage response, HttpStatusCode expected)
    {
        var text = await response.Content.ReadAsStringAsync();
        Assert.True(response.StatusCode == expected, $"Expected {(int)expected}, got {(int)response.StatusCode}: {text}");
        return JsonDocument.Parse(text).RootElement.Clone();
    }

    public static MultipartFormDataContent Form(Guid storeId, byte[]? photo, params (string Name, string Value)[] fields)
    {
        var form = new MultipartFormDataContent();
        Dictionary<string, string> values = new()
        {
            ["clientCaptureId"] = Guid.NewGuid().ToString(),
            ["storeId"] = storeId.ToString(),
            ["observedAt"] = "2026-12-14T11:05:00",
            ["utcOffsetMinutes"] = "120",
        };
        foreach (var (name, value) in fields)
        {
            values[name] = value;
        }

        foreach (var (name, value) in values)
        {
            form.Add(new StringContent(value), name);
        }

        if (photo is not null)
        {
            var file = new ByteArrayContent(photo);
            file.Headers.ContentType = new MediaTypeHeaderValue("image/jpeg");
            form.Add(file, "photo", "..\\..\\client name.jpg");
        }

        return form;
    }

    public static async Task<Guid> CreateStore(this HttpClient client)
    {
        var response = await client.PostAsJsonAsync("api/v1/store", new { name = "TEST store", latitude = 59.437, longitude = 24.7536, countryCode = "EE", city = "Tallinn" });
        return (await response.Json(HttpStatusCode.Created)).GetProperty("storeId").GetGuid();
    }
}
