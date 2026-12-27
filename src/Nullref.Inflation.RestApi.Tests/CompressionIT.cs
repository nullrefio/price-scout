using System.IO.Compression;
using Microsoft.AspNetCore.Hosting;
using Nullref.Inflation.DataStorage;

namespace Nullref.Inflation.RestApi.Tests;

public class CompressionIT : IDisposable
{
    private readonly CustomWebApplicationFactory _factory = new();
    private readonly string _files = Path.Combine(Path.GetTempPath(), "inflation-tests", Guid.NewGuid().ToString("N"));

    private static async Task<(byte[] Body, HttpResponseMessage Response)> Get(HttpClient client, string url, string? encoding)
    {
        var request = new HttpRequestMessage(HttpMethod.Get, url);
        if (encoding is not null)
        {
            request.Headers.AcceptEncoding.Add(new StringWithQualityHeaderValue(encoding));
        }

        var response = await client.SendAsync(request);
        Assert.Equal(HttpStatusCode.OK, response.StatusCode);
        return (await response.Content.ReadAsByteArrayAsync(), response);
    }

    private static byte[] Unpack(byte[] body, string encoding)
    {
        using var from = new MemoryStream(body);
        using Stream unpack = encoding == "br" ? new BrotliStream(from, CompressionMode.Decompress) : new GZipStream(from, CompressionMode.Decompress);
        using var to = new MemoryStream();
        unpack.CopyTo(to);
        return to.ToArray();
    }

    [Theory]
    [InlineData("gzip")]
    [InlineData("br")]
    public async Task AList_IsSentSmaller_AndReadsTheSame(string encoding)
    {
        using (var scope = _factory.Services.CreateScope())
        {
            var context = scope.ServiceProvider.GetRequiredService<DataContext>();
            context.Product.AddRange(Enumerable.Range(0, 100).Select(i => new DbEntity.Product { Gtin = $"{i:D14}", NameRaw = $"Product number {i}", Brand = "Meadow Lane" }));
            await context.SaveChangesAsync();
        }

        var client = await _factory.SignedIn();

        var (plain, asIs) = await Get(client, "/api/v1/product", null);
        var (small, packed) = await Get(client, "/api/v1/product", encoding);

        Assert.Empty(asIs.Content.Headers.ContentEncoding);
        Assert.Equal(encoding, Assert.Single(packed.Content.Headers.ContentEncoding));
        Assert.Contains("Accept-Encoding", packed.Headers.Vary);
        Assert.True(small.Length < plain.Length / 2, $"{small.Length} of {plain.Length}");
        Assert.Equal(plain, Unpack(small, encoding));
    }

    [Theory]
    [InlineData("photo.png")]
    [InlineData("bundle.zip")]
    public async Task WhatIsAlreadyPacked_IsNotPackedAgain(string name)
    {
        Directory.CreateDirectory(_files);
        await File.WriteAllBytesAsync(Path.Combine(_files, name), new byte[20000]);
        var client = _factory.WithWebHostBuilder(builder => builder.UseWebRoot(_files)).CreateClient();

        var (body, response) = await Get(client, "/" + name, "gzip");

        Assert.Empty(response.Content.Headers.ContentEncoding);
        Assert.Equal(20000, body.Length);
    }

    public void Dispose()
    {
        _factory.Dispose();
        if (Directory.Exists(_files))
        {
            Directory.Delete(_files, true);
        }

        GC.SuppressFinalize(this);
    }
}
