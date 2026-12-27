using System.Globalization;
using System.Net.Http.Json;
using System.Text.Json.Serialization;
using DuckDB.NET.Data;

namespace Nullref.Inflation.StoreImport.Sources;

/// <summary>What the Overture read gave.</summary>
public sealed record OvertureResult(string Release, IReadOnlyList<SourcePlace> Places, long Bytes);

/// <summary>
/// Reads one country's grocery places from the Overture Maps places theme: GeoParquet on the public S3 bucket, queried in place with DuckDB. Only the row groups whose <c>bbox</c> statistics overlap the country's boxes are fetched. The selection is cached on disk as a Parquet file with every column.
/// </summary>
public sealed class OvertureSource
{
    public const string CatalogUrl = "https://stac.overturemaps.org/catalog.json";
    public const string Bucket = "s3://overturemaps-us-west-2/release";

    /// <summary>Places Overture is less sure of than this are skipped. In the 2026-11-18.0 release most of what lies below it is a business filed under a shop category by mistake.</summary>
    public const double MinConfidence = 0.5;

    private readonly HttpClient _http;
    private readonly string _cacheFolder;
    private readonly ILogger _logger;
    private readonly int? _memoryLimitGb;

    /// <param name="memoryLimitGb">DuckDB's memory limit. By default it takes most of the machine's memory, which several importers running at once cannot share.</param>
    public OvertureSource(HttpClient http, string cacheFolder, ILogger logger, int? memoryLimitGb = null)
    {
        _memoryLimitGb = memoryLimitGb;
        _http = http ?? throw new ArgumentNullException(nameof(http));
        _cacheFolder = cacheFolder;
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
    }

    /// <summary>The latest release named by the STAC catalog, such as <c>2026-11-18.0</c>.</summary>
    public async Task<string> LatestRelease(CancellationToken cancellationToken)
    {
        using var request = new HttpRequestMessage(HttpMethod.Get, CatalogUrl);
        request.Headers.UserAgent.ParseAdd(OverpassSource.UserAgent);
        using var response = await _http.SendAsync(request, cancellationToken);
        response.EnsureSuccessStatusCode();
        var catalog = await response.Content.ReadFromJsonAsync<StacCatalog>(cancellationToken);
        return catalog?.Latest ?? throw new InvalidOperationException($"{CatalogUrl} names no latest release.");
    }

    /// <param name="files">Local Parquet files to read instead of the S3 release.</param>
    public static string SelectSql(string release, CountryProfile country, string? files = null)
    {
        var boxes = string.Join(" OR ", country.Boxes.Select(x => string.Create(CultureInfo.InvariantCulture, $"(bbox.xmin >= {x.MinLongitude} AND bbox.xmax <= {x.MaxLongitude} AND bbox.ymin >= {x.MinLatitude} AND bbox.ymax <= {x.MaxLatitude})")));
        var primary = string.Join(", ", GroceryCategories.OverturePrimary.Concat(GroceryCategories.OvertureFuel).Order(StringComparer.Ordinal).Select(x => $"'{x}'"));
        var confidence = MinConfidence.ToString(CultureInfo.InvariantCulture);
        return $"""
            SELECT *
            FROM read_parquet('{(files is null ? $"{Bucket}/{release}/theme=places/type=place/*" : Escape(files))}')
            WHERE ({boxes})
              AND addresses[1].country = '{country.Code}'
              AND confidence >= {confidence}
              AND coalesce(operating_status, 'open') <> 'permanently_closed'
              AND (taxonomy.primary IN ({primary}) OR list_contains(taxonomy.hierarchy, '{GroceryCategories.OvertureGroceryParent}'))
            """;
    }

    public async Task<OvertureResult> Read(string release, CountryProfile country, TimeSpan cacheAge, CancellationToken cancellationToken, string? files = null)
    {
        Directory.CreateDirectory(_cacheFolder);
        var path = Path.Combine(_cacheFolder, $"overture-full-{release}-{country.Code}.parquet");
        long bytes = 0;
        using var connection = new DuckDBConnection("DataSource=:memory:");
        await connection.OpenAsync(cancellationToken);
        if (_memoryLimitGb is { } limit)
        {
            await Execute(connection, $"SET memory_limit = '{limit}GB';", cancellationToken);
        }

        if (!File.Exists(path) || DateTime.UtcNow - File.GetLastWriteTimeUtc(path) >= cacheAge)
        {
            _logger.LogInformation("Overture {Release} {Country}: reading from {Source}", release, country.Code, files ?? "S3");
            var temporary = path + ".part";
            if (files is null)
            {
                await Execute(connection, "INSTALL httpfs; LOAD httpfs; SET s3_region = 'us-west-2'; CALL enable_logging('HTTP');", cancellationToken);
            }

            await Execute(connection, $"COPY ({SelectSql(release, country, files)}) TO '{Escape(temporary)}' (FORMAT parquet);", cancellationToken);
            if (files is null)
            {
                bytes = Convert.ToInt64(await Scalar(connection, "SELECT CAST(coalesce(sum(TRY_CAST(response.headers['Content-Length'] AS BIGINT)), 0) AS BIGINT) FROM duckdb_logs_parsed('HTTP') WHERE request.type = 'GET';", cancellationToken), CultureInfo.InvariantCulture);
            }

            File.Move(temporary, path, overwrite: true);
        }
        else
        {
            _logger.LogInformation("Overture {Release} {Country}: using the cached selection {Path}", release, country.Code, path);
        }

        var places = new List<SourcePlace>();
        using var command = connection.CreateCommand();
        command.CommandText = $"""
            SELECT id, names.primary, brand.names.primary, addresses[1].locality, addresses[1].region,
                   taxonomy.primary, taxonomy.hierarchy, taxonomy.alternates, confidence,
                   (bbox.ymin + bbox.ymax) / 2, (bbox.xmin + bbox.xmax) / 2, addresses[1].freeform, addresses[1].postcode
            FROM read_parquet('{Escape(path)}');
            """;
        using var reader = await command.ExecuteReaderAsync(cancellationToken);
        while (await reader.ReadAsync(cancellationToken))
        {
            var category = GroceryCategories.OvertureCategory(Text(reader, 5), List(reader, 6), List(reader, 7));
            if (category is null)
            {
                continue;
            }

            places.Add(new SourcePlace(
                StoreSourceConstants.Overture,
                reader.GetString(0),
                SourcePlace.Clean(Text(reader, 1)),
                SourcePlace.Clean(Text(reader, 2)),
                null,
                reader.GetDouble(9),
                reader.GetDouble(10),
                SourcePlace.Clean(Text(reader, 3)),
                SourcePlace.Clean(Text(reader, 4)),
                category,
                reader.IsDBNull(8) ? 0 : reader.GetDouble(8),
                Street: SourcePlace.Clean(Text(reader, 11)),
                PostalCode: SourcePlace.Clean(Text(reader, 12))));
        }

        return new OvertureResult(release, places, bytes);
    }

    private static string? Text(System.Data.Common.DbDataReader reader, int ordinal) => reader.IsDBNull(ordinal) ? null : reader.GetString(ordinal);

    private static List<string>? List(System.Data.Common.DbDataReader reader, int ordinal)
        => reader.IsDBNull(ordinal) ? null : ((System.Collections.IEnumerable)reader.GetValue(ordinal)).Cast<object?>().OfType<string>().ToList();

    private static string Escape(string path) => path.Replace("\\", "/").Replace("'", "''");

    private static async Task Execute(DuckDBConnection connection, string sql, CancellationToken cancellationToken)
    {
        using var command = connection.CreateCommand();
        command.CommandText = sql;
        await command.ExecuteNonQueryAsync(cancellationToken);
    }

    private static async Task<object?> Scalar(DuckDBConnection connection, string sql, CancellationToken cancellationToken)
    {
        using var command = connection.CreateCommand();
        command.CommandText = sql;
        return await command.ExecuteScalarAsync(cancellationToken);
    }

    private sealed class StacCatalog
    {
        [JsonPropertyName("latest")]
        public string? Latest { get; set; }
    }
}
