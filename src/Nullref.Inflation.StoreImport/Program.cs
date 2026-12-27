using System.Diagnostics;
using System.Globalization;
using System.Text.RegularExpressions;
using Nullref.Inflation.StoreImport.Import;
using Nullref.Inflation.StoreImport.Matching;
using Nullref.Inflation.StoreImport.Sources;
using Serilog;

namespace Nullref.Inflation.StoreImport;

/// <summary>
/// Pre-loads one country's grocery stores from OpenStreetMap and Overture Maps places into the <c>store</c> table. Re-runnable: a second run updates what changed and inserts nothing twice.
/// <code>dotnet run --project Nullref.Inflation.StoreImport -c Release -- --country EE [--states US-WA,US-OR] [--overture-release 2026-11-18.0] [--cache-hours 24] [--cache-folder path] [--source-folder D:\pricescout] [--dry-run true]</code>
/// </summary>
public partial class Program
{
    public static async Task<int> Main(string[] args)
    {
        CultureInfo.DefaultThreadCurrentCulture = new CultureInfo("en-US");
        Log.Logger = new LoggerConfiguration().WriteTo.Console().CreateLogger();

        try
        {
            var configuration = new ConfigurationBuilder().StandardConfig(args).Build();
            Log.Logger = new LoggerConfiguration()
                .ReadFrom.Configuration(configuration)
                .Enrich.FromLogContext()
                .CreateLogger();

            var connectionString = configuration.GetConnectionString("Default");
            if (string.IsNullOrWhiteSpace(connectionString))
            {
                Log.Fatal("ConnectionStrings:Default is not configured. Set ConnectionStrings__Default, or copy appsettings.development.example.json to appsettings.development.json for a Debug run.");
                return 1;
            }

            // Fail in seconds on a bad password or an unreachable server, not after minutes of reading the sources.
            await using (var probe = new Npgsql.NpgsqlConnection(connectionString))
            {
                await probe.OpenAsync();
                Log.Information("Connected to {Database} on {Host}", probe.Database, probe.Host);
            }

            if (bool.TryParse(configuration["check-connection"], out var onlyCheck) && onlyCheck)
            {
                return 0;
            }

            var country = CountryProfile.Find(configuration["country"]);
            if (country is null)
            {
                Log.Fatal("--country must be one of {Countries}", CountryProfile.Supported);
                return 1;
            }

            var subdivisions = country.Subdivisions;
            IReadOnlyCollection<string>? states = null;
            if (!string.IsNullOrWhiteSpace(configuration["states"]))
            {
                var codes = configuration["states"]!.Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries).Select(x => x.ToUpperInvariant()).ToHashSet();
                subdivisions = country.Subdivisions.Where(x => codes.Contains(x.Code)).ToList();
                if (!country.HasStates || subdivisions.Count != codes.Count)
                {
                    Log.Fatal("--states takes ISO 3166-2 codes of {Country}, such as US-WA", country.Code);
                    return 1;
                }

                states = subdivisions.Select(x => x.StateName!).ToList();
            }

            var dryRun = bool.TryParse(configuration["dry-run"], out var parsed) && parsed;
            var folder = configuration["source-folder"] is { Length: > 0 } root ? new SourceFolder(root) : null;
            var cacheHours = double.TryParse(configuration["cache-hours"], NumberStyles.Float, CultureInfo.InvariantCulture, out var hours) ? hours : 24d;
            if (folder is not null)
            {
                // The files on disk do not change under a release, so a selection made once serves every database.
                cacheHours = double.TryParse(configuration["cache-hours"], out var asked) ? asked : 24d * 365;
            }

            var cacheFolder = configuration["cache-folder"] ?? folder?.CacheFolder ?? Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "Nullref.Inflation.StoreImport");
            var overpassUrl = configuration["overpass-url"] ?? OverpassSource.DefaultUrl;

            using var loggerFactory = LoggerFactory.Create(x => x.AddSerilog());
            var logger = loggerFactory.CreateLogger<Program>();
            using var http = new HttpClient { Timeout = TimeSpan.FromMinutes(20) };
            using var cancellation = new CancellationTokenSource();
            Console.CancelKeyPress += (_, e) =>
            {
                e.Cancel = true;
                cancellation.Cancel();
            };

            var clock = Stopwatch.StartNew();
            var overture = new OvertureSource(http, cacheFolder, logger, int.TryParse(configuration["duckdb-memory-gb"], out var memoryGb) && memoryGb > 0 ? memoryGb : null);
            var release = folder is not null ? folder.OvertureRelease(configuration["overture-release"]) : configuration["overture-release"] ?? await overture.LatestRelease(cancellation.Token);
            if (!ReleasePattern().IsMatch(release))
            {
                Log.Fatal("--overture-release must look like 2026-11-18.0, not {Release}", release);
                return 1;
            }

            var overpass = new OverpassSource(http, overpassUrl, cacheFolder, TimeSpan.FromHours(cacheHours), logger);
            var keepDownloads = bool.TryParse(configuration["keep-downloads"], out var keep) && keep;
            var geofabrik = new GeofabrikSource(http, cacheFolder, logger, keepDownloads ? TimeSpan.FromHours(cacheHours) : null);
            var useGeofabrik = !string.Equals(configuration["osm-source"], "overpass", StringComparison.OrdinalIgnoreCase);
            var shops = new List<SourcePlace>();
            var places = new List<PlaceNode>();
            long osmBytes = 0;
            var localFiles = folder?.OpenStreetMapFiles(subdivisions).ToDictionary(x => x.Subdivision.Code, x => x.Path);
            foreach (var subdivision in subdivisions)
            {
                var result = localFiles is not null
                    ? SourceFolder.ReadOpenStreetMap(subdivision, localFiles[subdivision.Code], cancellation.Token)
                    : useGeofabrik && GeofabrikSource.CanRead(subdivision)
                    ? await geofabrik.Read(subdivision, cancellation.Token)
                    : await overpass.Download(country.Code, subdivision, cancellation.Token);
                Log.Information("OpenStreetMap {Subdivision}: {Shops} shops, {Places} settlements, {Bytes:N0} bytes downloaded", subdivision.Code, result.Shops.Count, result.Places.Count, result.Bytes);
                shops.AddRange(result.Shops);
                places.AddRange(result.Places);
                osmBytes += result.Bytes;
            }

            var osmTime = clock.Elapsed;
            var overtureResult = await overture.Read(release, country, TimeSpan.FromHours(cacheHours), cancellation.Token, folder?.OvertureFiles(release));
            Log.Information("Overture {Release} {Country}: {Places} places, {Bytes:N0} bytes downloaded", release, country.Code, overtureResult.Places.Count, overtureResult.Bytes);
            var overtureTime = clock.Elapsed - osmTime;

            var merger = new StoreMerger(country, new CityResolver(places));
            var merged = merger.Merge(shops, overtureResult.Places);
            if (states is not null)
            {
                merged = merged.Where(x => x.State is not null && states.Contains(x.State)).ToList();
            }

            if (configuration["dump"] is { Length: > 0 } dump)
            {
                await File.WriteAllLinesAsync(dump, MergedStoreCsv.Lines(merged), cancellation.Token);
                Log.Information("Merged stores written to {Path}", dump);
            }

            var options = new DbContextOptionsBuilder<DataContext>().UseInflationNpgsql(connectionString).Options;
            var importer = new StoreImporter(() => new DataContext(new ContextStartup(StoreImporter.Modifier), options), logger);
            var report = await importer.Import(country, merged, states, dryRun, cancellation.Token);

            WriteSummary(country, release, dryRun, shops.Count, places.Count, overtureResult.Places.Count, osmBytes, overtureResult.Bytes, merged, merger.Report, report, osmTime, overtureTime, clock.Elapsed);
            return 0;
        }
        catch (Exception ex)
        {
            Log.Fatal(ex, "Store import terminated unexpectedly");
            return 1;
        }
        finally
        {
            await Log.CloseAndFlushAsync();
        }
    }

    private static void WriteSummary(CountryProfile country, string release, bool dryRun, int osmShops, int osmPlaces, int overturePlaces, long osmBytes, long overtureBytes, List<MergedStore> merged, MergeReport merge, ImportReport import, TimeSpan osmTime, TimeSpan overtureTime, TimeSpan total)
    {
        var lines = new List<string>
        {
            $"Store import {country.Code}{(dryRun ? " (dry run: nothing written)" : string.Empty)}",
            $"  Sources: OpenStreetMap ({osmShops} shops, {osmPlaces} settlements, {osmBytes:N0} bytes, {osmTime:hh\\:mm\\:ss}); Overture places {release} ({overturePlaces} places, {overtureBytes:N0} bytes, {overtureTime:hh\\:mm\\:ss})",
            "  Places per source and category:",
        };
        lines.AddRange(merge.CategoryCounts.OrderBy(x => x.Key, StringComparer.Ordinal).Select(x => $"    {x.Key}: {x.Value}"));
        lines.Add("  Skipped:");
        lines.AddRange(merge.Skipped.OrderBy(x => x.Key, StringComparer.Ordinal).Select(x => $"    {x.Key}: {x.Value}"));
        lines.Add($"  Merge: {merged.Count} stores; OpenStreetMap duplicates merged {merge.OpenStreetMapDuplicates}; Overture matched to OpenStreetMap {merge.OvertureMatchedToOpenStreetMap}; Overture duplicates merged {merge.OvertureDuplicates}; primary OpenStreetMap {merged.Count(x => x.Primary.Source == StoreSourceConstants.OpenStreetMap)}, Overture {merged.Count(x => x.Primary.Source == StoreSourceConstants.Overture)}");
        lines.Add($"  Fields: city from nearest settlement {merge.CitiesFromPlaces}; chain from operator {merge.ChainsFromOperator}; extra chain spellings folded {merge.ChainSpellingsUnified}; with a chain {merged.Count(x => x.Chain is not null)}");
        lines.Add($"  Database: inserted {import.Inserted}; updated {import.Updated}; unchanged {import.Unchanged}; found by id {import.FoundById}; matched to a person's store {import.MatchedToUserStore}; matched to an imported store by position and name {import.MatchedToImportedStore}; ids attached {import.SourceIdsAttached}; promoted to OpenStreetMap {import.PromotedToOpenStreetMap} (blocked, id held elsewhere: {import.PromotionsBlocked}); ids held by another store {import.IdsHeldByAnotherStore}; held by a store in another country {import.SkippedOtherCountry}; disappeared from the sources {import.Disappeared.Count}");
        lines.Add($"  Run time {total:hh\\:mm\\:ss}");
        Log.Information("{Summary}", string.Join(Environment.NewLine, lines));
    }

    [GeneratedRegex(@"^\d{4}-\d{2}-\d{2}\.\d+$")]
    private static partial Regex ReleasePattern();
}
