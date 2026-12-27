namespace Nullref.Inflation.StoreImport.Sources;

/// <summary>
/// The full source files kept on disk (<c>--source-folder</c>), so that every database is updated from the same input and nothing is downloaded during an update.
/// <code>osm\geofabrik-{subdivision}.osm.pbf, or osm\osm-{subdivision}.json (an Overpass reply); overture\{release}\places\*.parquet; cache\ (written here)</code>
/// </summary>
public sealed class SourceFolder
{
    private readonly string _root;

    public SourceFolder(string root)
    {
        _root = root ?? throw new ArgumentNullException(nameof(root));
    }

    /// <summary>Where the per-country selections from the Overture files are kept.</summary>
    public string CacheFolder => Path.Combine(_root, "cache");

    /// <summary>The newest release folder under <c>overture</c>, or the one asked for.</summary>
    public string OvertureRelease(string? release)
    {
        var overture = Path.Combine(_root, "overture");
        release ??= Directory.Exists(overture)
            ? Directory.GetDirectories(overture).Select(Path.GetFileName).Order(StringComparer.Ordinal).LastOrDefault()
            : null;
        if (release is null || !Directory.Exists(Path.Combine(overture, release, "places")) || Directory.GetFiles(Path.Combine(overture, release, "places"), "*.parquet").Length == 0)
        {
            throw new FileNotFoundException($"No Overture places files under {overture}.");
        }

        return release;
    }

    public string OvertureFiles(string release) => Path.Combine(_root, "overture", release, "places", "*.parquet").Replace('\\', '/');

    /// <summary>The OpenStreetMap file of each subdivision. Throws when one is missing, so that a half-downloaded folder updates nothing.</summary>
    public IReadOnlyList<(Subdivision Subdivision, string Path)> OpenStreetMapFiles(IReadOnlyList<Subdivision> subdivisions)
    {
        var files = subdivisions.Select(x => (Subdivision: x, Path: new[] { $"geofabrik-{x.Code}.osm.pbf", $"osm-{x.Code}.json" }
            .Select(name => System.IO.Path.Combine(_root, "osm", name))
            .FirstOrDefault(File.Exists))).ToList();
        var missing = files.Where(x => x.Path is null).Select(x => x.Subdivision.Code).ToList();
        if (missing.Count > 0)
        {
            throw new FileNotFoundException($"No OpenStreetMap file in {System.IO.Path.Combine(_root, "osm")} for {string.Join(", ", missing)}.");
        }

        return files.Select(x => (x.Subdivision, x.Path!)).ToList();
    }

    public static OverpassResult ReadOpenStreetMap(Subdivision subdivision, string path, CancellationToken cancellationToken)
    {
        var stateCode = subdivision.StateName is null ? null : subdivision.Code;
        if (path.EndsWith(".pbf", StringComparison.OrdinalIgnoreCase))
        {
            return GeofabrikSource.Parse(path, stateCode, cancellationToken);
        }

        using var stream = File.OpenRead(path);
        return OverpassSource.Parse(stream, stateCode);
    }
}
