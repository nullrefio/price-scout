using System.Globalization;
using System.Net;
using System.Text.Json;

namespace Nullref.Inflation.StoreImport.Sources;

/// <summary>What one subdivision's OpenStreetMap download gave.</summary>
public sealed record OverpassResult(IReadOnlyList<SourcePlace> Shops, IReadOnlyList<PlaceNode> Places, long Bytes);

/// <summary>
/// Downloads grocery shops and named settlements from the Overpass API, one subdivision at a time, and parses the reply. Downloads are cached on disk.
/// Politeness: one query at a time, a pause between queries, a User-Agent that names the tool and no person, and an exponential back-off on 429, 502, 503 and 504 (overpass-api.de answers 502 when its queue is full) and on a reply that reports a server-side timeout.
/// </summary>
public sealed class OverpassSource
{
    public const string DefaultUrl = "https://overpass-api.de/api/interpreter";
    public const string UserAgent = "Nullref.Inflation.StoreImport/1.0 (grocery price tracker; store pre-load)";

    /// <summary>The settlement kinds a store's city can come from. Suburbs and neighbourhoods are left out: they name a district, not the city.</summary>
    public static readonly IReadOnlyList<string> PlaceKinds = ["city", "town", "village", "hamlet"];

    private static readonly TimeSpan s_pauseBetweenQueries = TimeSpan.FromSeconds(5);
    private static readonly TimeSpan s_firstRetryDelay = TimeSpan.FromSeconds(30);
    private static readonly TimeSpan s_longestRetryDelay = TimeSpan.FromMinutes(10);
    private const int MaxAttempts = 12;

    private readonly HttpClient _http;
    private readonly string _url;
    private readonly string _cacheFolder;
    private readonly TimeSpan _cacheAge;
    private readonly ILogger _logger;
    private bool _queried;

    public OverpassSource(HttpClient http, string url, string cacheFolder, TimeSpan cacheAge, ILogger logger)
    {
        _http = http ?? throw new ArgumentNullException(nameof(http));
        _url = url;
        _cacheFolder = cacheFolder;
        _cacheAge = cacheAge;
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
    }

    /// <summary>
    /// The query for one subdivision. It declares modest limits (300 s, 256 MiB): the server admits a query only when its declared time and memory fit, so a query declaring 900 s and 1 GiB waited through ten 502/504 replies where this one ran at once. A state's reply is a few MB.
    /// </summary>
    public static string Query(string countryCode, Subdivision subdivision)
    {
        var area = subdivision.Code == countryCode
            ? $"area[\"ISO3166-1\"=\"{countryCode}\"][admin_level=2]->.a;"
            : $"area[\"ISO3166-2\"=\"{subdivision.Code}\"][admin_level=4]->.a;";
        var shops = string.Join('|', GroceryCategories.OpenStreetMapShops.Order(StringComparer.Ordinal));
        var places = string.Join('|', PlaceKinds);
        return $"[out:json][timeout:300][maxsize:268435456];\n{area}\nnwr[\"shop\"~\"^({shops})$\"](area.a);\nout center tags qt;\nnode[\"place\"~\"^({places})$\"][\"name\"](area.a);\nout qt;";
    }

    public async Task<OverpassResult> Download(string countryCode, Subdivision subdivision, CancellationToken cancellationToken)
    {
        Directory.CreateDirectory(_cacheFolder);
        var path = Path.Combine(_cacheFolder, $"osm-{subdivision.Code}.json");
        var cached = File.Exists(path) && DateTime.UtcNow - File.GetLastWriteTimeUtc(path) < _cacheAge;
        if (!cached)
        {
            await Fetch(Query(countryCode, subdivision), path, cancellationToken);
        }
        else
        {
            _logger.LogInformation("OpenStreetMap {Subdivision}: using the cached download {Path}", subdivision.Code, path);
        }

        await using var stream = File.OpenRead(path);
        var result = Parse(stream, subdivision.StateName is null ? null : subdivision.Code);
        return result with { Bytes = cached ? 0 : new FileInfo(path).Length };
    }

    private async Task Fetch(string query, string path, CancellationToken cancellationToken)
    {
        if (_queried)
        {
            await Task.Delay(s_pauseBetweenQueries, cancellationToken);
        }

        _queried = true;
        var delay = s_firstRetryDelay;
        for (var attempt = 1; ; attempt++)
        {
            string? failure;
            try
            {
                using var request = new HttpRequestMessage(HttpMethod.Post, _url) { Content = new FormUrlEncodedContent([new KeyValuePair<string, string>("data", query)]) };
                request.Headers.UserAgent.ParseAdd(UserAgent);
                using var response = await _http.SendAsync(request, HttpCompletionOption.ResponseHeadersRead, cancellationToken);
                if (response.IsSuccessStatusCode)
                {
                    var temporary = path + ".part";
                    await using (var file = File.Create(temporary))
                    {
                        await response.Content.CopyToAsync(file, cancellationToken);
                    }

                    failure = ServerRemark(temporary);
                    if (failure is null)
                    {
                        File.Move(temporary, path, overwrite: true);
                        return;
                    }

                    File.Delete(temporary);
                }
                else if (response.StatusCode is HttpStatusCode.TooManyRequests or HttpStatusCode.BadGateway or HttpStatusCode.ServiceUnavailable or HttpStatusCode.GatewayTimeout)
                {
                    failure = $"HTTP {(int)response.StatusCode}";
                }
                else
                {
                    throw new InvalidOperationException($"Overpass answered HTTP {(int)response.StatusCode}: {await response.Content.ReadAsStringAsync(cancellationToken)}");
                }
            }
            catch (HttpRequestException ex)
            {
                failure = ex.Message;
            }
            catch (TaskCanceledException ex) when (!cancellationToken.IsCancellationRequested)
            {
                failure = $"timed out ({ex.Message})";
            }

            if (attempt == MaxAttempts)
            {
                throw new InvalidOperationException($"Overpass failed {MaxAttempts} times; last: {failure}");
            }

            _logger.LogWarning("Overpass attempt {Attempt} failed ({Failure}); retrying in {Delay}", attempt, failure, delay);
            await Task.Delay(delay, cancellationToken);
            delay = delay * 2 > s_longestRetryDelay ? s_longestRetryDelay : delay * 2;
        }
    }

    /// <summary>Overpass answers 200 with a <c>remark</c> when the query timed out or ran out of memory on the server; the elements are then incomplete.</summary>
    private static string? ServerRemark(string path)
    {
        using var stream = File.OpenRead(path);
        using var document = JsonDocument.Parse(stream);
        return document.RootElement.TryGetProperty("remark", out var remark) && remark.GetString() is { } text && text.Contains("error", StringComparison.OrdinalIgnoreCase)
            ? text
            : null;
    }

    /// <summary>Parses an Overpass JSON reply into grocery shops and settlements.</summary>
    /// <param name="stateCode">The ISO 3166-2 code to give every element, or null.</param>
    public static OverpassResult Parse(Stream json, string? stateCode)
    {
        using var document = JsonDocument.Parse(json);
        var shops = new List<SourcePlace>();
        var places = new List<PlaceNode>();
        foreach (var element in document.RootElement.GetProperty("elements").EnumerateArray())
        {
            if (!element.TryGetProperty("tags", out var tagsElement))
            {
                continue;
            }

            var tags = tagsElement.EnumerateObject().ToDictionary(x => x.Name, x => x.Value.GetString(), StringComparer.Ordinal);
            var type = element.GetProperty("type").GetString()!;
            var id = element.GetProperty("id").GetInt64().ToString(CultureInfo.InvariantCulture);
            var position = element.TryGetProperty("center", out var center) ? center : element;
            if (!position.TryGetProperty("lat", out var latitude) || !position.TryGetProperty("lon", out var longitude))
            {
                continue;
            }

            var shop = tags.GetValueOrDefault("shop");
            if (GroceryCategories.IsGroceryShop(shop))
            {
                shops.Add(SourcePlace.FromOpenStreetMap($"{type}/{id}", x => tags.GetValueOrDefault(x), shop!, latitude.GetDouble(), longitude.GetDouble(), stateCode));
            }
            else if (type == "node" && tags.GetValueOrDefault("place") is { } kind && PlaceKinds.Contains(kind) && SourcePlace.Clean(tags.GetValueOrDefault("name")) is { } name)
            {
                places.Add(new PlaceNode(name, kind, latitude.GetDouble(), longitude.GetDouble(), stateCode));
            }
        }

        return new OverpassResult(shops, places, 0);
    }
}
