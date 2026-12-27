using OsmSharp;
using OsmSharp.Streams;

namespace Nullref.Inflation.StoreImport.Sources;

/// <summary>
/// Reads grocery shops and named settlements from a Geofabrik country extract (<c>.osm.pbf</c>) with OsmSharp, a .NET reader (DuckDB's GDAL reader drops closed ways, so it loses every shop mapped as a building). It gives the same <see cref="OverpassResult"/> as <see cref="OverpassSource"/>, with the same ids (<c>node/1</c>, <c>way/2</c>, <c>relation/3</c>), so stores imported either way match.
/// Geofabrik is meant for bulk download. The Overpass API is not, and answers 502 for hours when busy.
/// </summary>
public sealed class GeofabrikSource
{
    public const string BaseUrl = "https://download.geofabrik.de/";

    /// <summary>The extract path for a country, or for one of its subdivisions where the download is split. Countries with no entry (Ireland, which Geofabrik joins to Northern Ireland, and San Marino, which it files under Italy) are read from Overpass instead.</summary>
    private static readonly Dictionary<string, string> s_paths = BuildPaths();

    /// <summary>
    /// The openstreetmap.fr extract server, which gives about 3 MB/s where Geofabrik gives about 0.5 MB/s (measured 2026-12-15), for the countries it carries. Its Great Britain file is the whole United Kingdom, Northern Ireland included. It is tried first, and Geofabrik is the fallback.
    /// </summary>
    public const string MirrorUrl = "https://download.openstreetmap.fr/extracts/";

    private static readonly Dictionary<string, string> s_mirrorPaths = new(StringComparer.Ordinal)
    {
        ["DE"] = "europe/germany", ["FR"] = "europe/france", ["IT"] = "europe/italy", ["ES"] = "europe/spain", ["PL"] = "europe/poland",
        ["NL"] = "europe/netherlands", ["SE"] = "europe/sweden", ["BE"] = "europe/belgium", ["PT"] = "europe/portugal", ["CH"] = "europe/switzerland",
        ["DK"] = "europe/denmark", ["GB"] = "europe/united_kingdom",
    };

    private readonly HttpClient _http;
    private readonly string _cacheFolder;
    private readonly ILogger _logger;

    private readonly TimeSpan? _keepFor;

    /// <param name="keepFor">When set, the extract stays on disk after reading and is read again instead of downloaded while younger than this. Otherwise it is deleted.</param>
    public GeofabrikSource(HttpClient http, string cacheFolder, ILogger logger, TimeSpan? keepFor = null)
    {
        _keepFor = keepFor;
        _http = http ?? throw new ArgumentNullException(nameof(http));
        _cacheFolder = cacheFolder;
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
    }

    public static bool CanRead(Subdivision subdivision) => s_paths.ContainsKey(subdivision.Code);

    public static string? PathFor(string code) => s_paths.GetValueOrDefault(code);

    private static Dictionary<string, string> BuildPaths()
    {
        var paths = new Dictionary<string, string>(StringComparer.Ordinal)
        {
            ["LV"] = "europe/latvia", ["EE"] = "europe/estonia", ["LT"] = "europe/lithuania", ["LI"] = "europe/liechtenstein", ["MC"] = "europe/monaco",
            ["AD"] = "europe/andorra", ["MT"] = "europe/malta", ["IS"] = "europe/iceland", ["LU"] = "europe/luxembourg", ["CY"] = "europe/cyprus",
            ["ME"] = "europe/montenegro", ["XK"] = "europe/kosovo", ["MK"] = "europe/macedonia", ["AL"] = "europe/albania", ["MD"] = "europe/moldova",
            ["SI"] = "europe/slovenia", ["BA"] = "europe/bosnia-herzegovina", ["HR"] = "europe/croatia", ["SK"] = "europe/slovakia", ["BG"] = "europe/bulgaria",
            ["RS"] = "europe/serbia", ["FI"] = "europe/finland", ["DK"] = "europe/denmark", ["NO"] = "europe/norway", ["AT"] = "europe/austria",
            ["CH"] = "europe/switzerland", ["BY"] = "europe/belarus", ["HU"] = "europe/hungary", ["CZ"] = "europe/czech-republic", ["PT"] = "europe/portugal",
            ["GR"] = "europe/greece", ["BE"] = "europe/belgium", ["SE"] = "europe/sweden", ["NL"] = "europe/netherlands", ["RO"] = "europe/romania",
            ["UA"] = "europe/ukraine", ["PL"] = "europe/poland", ["ES"] = "europe/spain", ["GB"] = "europe/great-britain", ["IT"] = "europe/italy",
            ["FR"] = "europe/france", ["DE"] = "europe/germany",
        };
        foreach (var (code, name) in new[]
        {
            ("CA-AB", "alberta"), ("CA-BC", "british-columbia"), ("CA-MB", "manitoba"), ("CA-NB", "new-brunswick"), ("CA-NL", "newfoundland-and-labrador"),
            ("CA-NS", "nova-scotia"), ("CA-NT", "northwest-territories"), ("CA-NU", "nunavut"), ("CA-ON", "ontario"), ("CA-PE", "prince-edward-island"),
            ("CA-QC", "quebec"), ("CA-SK", "saskatchewan"), ("CA-YT", "yukon"),
        })
        {
            paths[code] = $"north-america/canada/{name}";
        }

        return paths;
    }

    public async Task<OverpassResult> Read(Subdivision subdivision, CancellationToken cancellationToken)
    {
        var path = s_paths[subdivision.Code];
        Directory.CreateDirectory(_cacheFolder);
        var file = Path.Combine(_cacheFolder, $"geofabrik-{subdivision.Code}.osm.pbf");
        var cached = _keepFor is { } age && File.Exists(file) && DateTime.UtcNow - File.GetLastWriteTimeUtc(file) < age;
        var bytes = cached ? 0 : await Download(subdivision.Code, $"{BaseUrl}{path}-latest.osm.pbf", file, cancellationToken);
        var result = await Task.Run(() => Parse(file, subdivision.StateName is null ? null : subdivision.Code, cancellationToken), cancellationToken);
        if (_keepFor is null)
        {
            File.Delete(file);
        }

        return result with { Bytes = bytes };
    }

    /// <summary>
    /// Two passes over the file. The first reads the ways (they follow the nodes in the file) and keeps the grocery ones with the ids of their nodes. The second reads the nodes: grocery shops, settlements, and the corners of those ways, whose bounding-box centre is the way's position, as Overpass's <c>out center</c> gives it.
    /// Relations are not read: a shop mapped as a relation is rare, and Overture fills most of them.
    /// </summary>
    public static OverpassResult Parse(string file, string? stateCode, CancellationToken cancellationToken)
    {
        var ways = new List<(long Id, long[] Nodes, Dictionary<string, string> Tags)>();
        using (var stream = File.OpenRead(file))
        {
            foreach (var element in new PBFOsmStreamSource(stream))
            {
                cancellationToken.ThrowIfCancellationRequested();
                if (element is Way way && way.Id is { } id && way.Nodes is { Length: > 0 } && way.Tags is not null && way.Tags.TryGetValue("shop", out var shop) && GroceryCategories.IsGroceryShop(shop))
                {
                    ways.Add((id, way.Nodes, way.Tags.ToDictionary(x => x.Key, x => x.Value, StringComparer.Ordinal)));
                }
            }
        }

        var wanted = ways.SelectMany(x => x.Nodes).ToHashSet();
        var corners = new Dictionary<long, (double Latitude, double Longitude)>();
        var shops = new List<SourcePlace>();
        var places = new List<PlaceNode>();
        using (var stream = File.OpenRead(file))
        {
            foreach (var element in new PBFOsmStreamSource(stream))
            {
                cancellationToken.ThrowIfCancellationRequested();
                if (element is not Node node || node.Id is not { } id || node.Latitude is not { } latitude || node.Longitude is not { } longitude)
                {
                    continue;
                }

                if (wanted.Contains(id))
                {
                    corners[id] = (latitude, longitude);
                }

                if (node.Tags is null || node.Tags.Count == 0)
                {
                    continue;
                }

                if (node.Tags.TryGetValue("shop", out var shop) && GroceryCategories.IsGroceryShop(shop))
                {
                    shops.Add(Place($"node/{id}", node.Tags.ToDictionary(x => x.Key, x => x.Value, StringComparer.Ordinal), shop, latitude, longitude, stateCode));
                }
                else if (node.Tags.TryGetValue("place", out var kind) && OverpassSource.PlaceKinds.Contains(kind) && SourcePlace.Clean(node.Tags.TryGetValue("name", out var name) ? name : null) is { } placeName)
                {
                    places.Add(new PlaceNode(placeName, kind, latitude, longitude, stateCode));
                }
            }
        }

        foreach (var (id, nodes, tags) in ways)
        {
            var known = nodes.Where(corners.ContainsKey).Select(x => corners[x]).ToList();
            if (known.Count == 0)
            {
                continue;
            }

            shops.Add(Place($"way/{id}", tags, tags["shop"], (known.Min(x => x.Latitude) + known.Max(x => x.Latitude)) / 2, (known.Min(x => x.Longitude) + known.Max(x => x.Longitude)) / 2, stateCode));
        }

        return new OverpassResult(shops, places, 0);
    }

    private static SourcePlace Place(string id, Dictionary<string, string> tags, string shop, double latitude, double longitude, string? stateCode)
        => SourcePlace.FromOpenStreetMap(id, x => tags.GetValueOrDefault(x), shop, latitude, longitude, stateCode);

    private async Task<long> Download(string code, string geofabrikUrl, string file, CancellationToken cancellationToken)
    {
        if (s_mirrorPaths.TryGetValue(code, out var mirror))
        {
            try
            {
                return await Fetch($"{MirrorUrl}{mirror}.osm.pbf", file, cancellationToken);
            }
            catch (Exception exception) when (exception is HttpRequestException or IOException && !cancellationToken.IsCancellationRequested)
            {
                _logger.LogWarning(exception, "The mirror failed for {Code}; using Geofabrik", code);
            }
        }

        return await Fetch(geofabrikUrl, file, cancellationToken);
    }

    private async Task<long> Fetch(string url, string file, CancellationToken cancellationToken)
    {
        _logger.LogInformation("OpenStreetMap: downloading {Url}", url);
        var temporary = file + ".part";
        using var request = new HttpRequestMessage(HttpMethod.Get, url);
        request.Headers.UserAgent.ParseAdd(OverpassSource.UserAgent);
        using var response = await _http.SendAsync(request, HttpCompletionOption.ResponseHeadersRead, cancellationToken);
        response.EnsureSuccessStatusCode();
        await using (var target = File.Create(temporary))
        {
            await response.Content.CopyToAsync(target, cancellationToken);
        }

        File.Move(temporary, file, overwrite: true);
        return new FileInfo(file).Length;
    }
}
