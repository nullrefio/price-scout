using System.Net.Http.Headers;
using System.Net.Http.Json;
using System.Text;
using System.Text.Json;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Kroger.Services;

public interface IKrogerProducts
{
    /// <summary>Those of <paramref name="productIds"/> that Kroger sells; empty when none or when it cannot be asked. Never throws.</summary>
    Task<IReadOnlyList<string>> Existing(IReadOnlyCollection<string> productIds, CancellationToken cancellationToken = default);
}

/// <summary>
/// Kroger's public Products API, with client credentials. Nothing it returns is kept: its terms forbid building a database from the content or caching it beyond the reply's cache header, and the replies carry none.
/// </summary>
public class KrogerProducts : IKrogerProducts
{
    private static readonly TimeSpan s_renewBefore = TimeSpan.FromMinutes(1);

    private readonly KrogerSettings _settings;
    private readonly ILogger<KrogerProducts> _logger;
    private readonly HttpClient _client;
    private readonly SemaphoreSlim _tokenLock = new(1, 1);
    private string? _token;
    private DateTime _tokenExpires;

    public KrogerProducts(KrogerSettings settings, ILogger<KrogerProducts> logger)
        : this(settings, logger, new HttpClient { Timeout = TimeSpan.FromSeconds(10) })
    {
    }

    internal KrogerProducts(KrogerSettings settings, ILogger<KrogerProducts> logger, HttpClient client)
    {
        _settings = settings.ThrowIfArgumentNull();
        _logger = logger.ThrowIfArgumentNull();
        _client = client;
    }

    public async Task<IReadOnlyList<string>> Existing(IReadOnlyCollection<string> productIds, CancellationToken cancellationToken = default)
    {
        if (!_settings.IsConfigured || productIds.Count == 0)
        {
            return [];
        }

        try
        {
            using var request = new HttpRequestMessage(HttpMethod.Get, $"{_settings.BaseUrl}products?filter.productId={string.Join(',', productIds)}");
            request.Headers.Authorization = new AuthenticationHeaderValue("Bearer", await Token(cancellationToken));
            using var response = await _client.SendAsync(request, cancellationToken);
            if (!response.IsSuccessStatusCode)
            {
                if (response.StatusCode == System.Net.HttpStatusCode.Unauthorized)
                {
                    _token = null;
                }

                _logger.LogWarning("Kroger's product search answered {Status}", (int)response.StatusCode);
                return [];
            }

            var body = await response.Content.ReadFromJsonAsync<JsonElement>(cancellationToken);
            return body.GetProperty("data").EnumerateArray()
                .Select(x => x.GetProperty("productId").GetString())
                .OfType<string>()
                .Where(productIds.Contains)
                .ToList();
        }
        catch (Exception exception) when (exception is HttpRequestException or TaskCanceledException or JsonException or KeyNotFoundException or InvalidOperationException && !cancellationToken.IsCancellationRequested)
        {
            _logger.LogWarning(exception, "Kroger's product search could not be used");
            return [];
        }
    }

    private async Task<string> Token(CancellationToken cancellationToken)
    {
        await _tokenLock.WaitAsync(cancellationToken);
        try
        {
            if (_token is not null && DateTime.UtcNow < _tokenExpires)
            {
                return _token;
            }

            using var request = new HttpRequestMessage(HttpMethod.Post, _settings.BaseUrl + "connect/oauth2/token")
            {
                Content = new FormUrlEncodedContent(new Dictionary<string, string> { ["grant_type"] = "client_credentials", ["scope"] = "product.compact" }),
            };
            request.Headers.Authorization = new AuthenticationHeaderValue("Basic", Convert.ToBase64String(Encoding.UTF8.GetBytes($"{_settings.ClientId}:{_settings.ClientSecret}")));
            using var response = await _client.SendAsync(request, cancellationToken);
            response.EnsureSuccessStatusCode();
            var body = await response.Content.ReadFromJsonAsync<JsonElement>(cancellationToken);
            _tokenExpires = DateTime.UtcNow.AddSeconds(body.GetProperty("expires_in").GetInt32()) - s_renewBefore;
            return _token = body.GetProperty("access_token").GetString()!;
        }
        finally
        {
            _tokenLock.Release();
        }
    }
}
