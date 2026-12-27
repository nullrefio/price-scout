using System.IO.Compression;
using System.Net.Http.Headers;

namespace Nullref.Inflation.AdminApi.Tests;

public class CompressionTests : IDisposable
{
    private readonly AdminApiFactory _factory = new();

    [Theory]
    [InlineData("gzip")]
    [InlineData("br")]
    public async Task ALongAnswer_IsSentSmaller_AndReadsTheSame(string encoding)
    {
        var client = await _factory.SignedIn();
        // The description of the API: long whatever the database holds.
        const string url = "api/swagger/v1/swagger.json";

        var plain = await client.GetByteArrayAsync(url);
        var request = new HttpRequestMessage(HttpMethod.Get, url);
        request.Headers.AcceptEncoding.Add(new StringWithQualityHeaderValue(encoding));
        var response = await client.SendAsync(request);
        response.EnsureSuccessStatusCode();
        var small = await response.Content.ReadAsByteArrayAsync();

        Assert.Equal(encoding, Assert.Single(response.Content.Headers.ContentEncoding));
        Assert.True(small.Length < plain.Length / 2, $"{small.Length} of {plain.Length}");
        using var from = new MemoryStream(small);
        using Stream unpack = encoding == "br" ? new BrotliStream(from, CompressionMode.Decompress) : new GZipStream(from, CompressionMode.Decompress);
        using var to = new MemoryStream();
        await unpack.CopyToAsync(to);
        Assert.Equal(plain.Length, to.Length);
    }

    public void Dispose()
    {
        _factory.Dispose();
        GC.SuppressFinalize(this);
    }
}
