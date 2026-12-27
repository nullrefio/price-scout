using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Utilities;
using Nullref.Inflation.StoreImport.Matching;
using Nullref.Inflation.StoreImport.Sources;

namespace Nullref.Inflation.StoreImport.Import;

/// <summary>What the database step did, for the run report.</summary>
public sealed class ImportReport
{
    public int Inserted { get; set; }
    public int Updated { get; set; }
    public int Unchanged { get; set; }
    public int FoundById { get; set; }
    public int MatchedToUserStore { get; set; }
    public int MatchedToImportedStore { get; set; }
    public int SourceIdsAttached { get; set; }
    public int PromotedToOpenStreetMap { get; set; }
    public int PromotionsBlocked { get; set; }
    public int IdsHeldByAnotherStore { get; set; }
    public int SkippedOtherCountry { get; set; }
    public List<string> Disappeared { get; } = [];
}

/// <summary>
/// Writes merged stores into the <c>store</c> table. A re-run with the same input changes nothing.
/// <list type="bullet">
/// <item>A merged store whose source ids are already known updates that store.</item>
/// <item>Otherwise one that matches an existing store by <see cref="StoreMatch"/> is attached to it: its source ids are added, and a person's store keeps its own fields.</item>
/// <item>Otherwise it is inserted.</item>
/// <item>A store is never deleted. Imported stores whose ids no source returned are reported.</item>
/// </list>
/// </summary>
public sealed class StoreImporter
{
    public const string Modifier = "store-import";

    private readonly Func<DataContext> _contextFactory;
    private readonly ILogger _logger;
    private readonly int _batchSize;

    public StoreImporter(Func<DataContext> contextFactory, ILogger logger, int batchSize = 1000)
    {
        _contextFactory = contextFactory ?? throw new ArgumentNullException(nameof(contextFactory));
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
        _batchSize = batchSize;
    }

    /// <param name="states">When only part of a country was imported, the state names it covered; stores elsewhere are not reported as disappeared.</param>
    public async Task<ImportReport> Import(CountryProfile country, IReadOnlyList<MergedStore> merged, IReadOnlyCollection<string>? states, bool dryRun, CancellationToken cancellationToken)
    {
        var report = new ImportReport();
        Dictionary<Guid, DbEntity.Store> stores;
        Dictionary<(StoreSourceConstants, string), Guid> owners;
        List<DbEntity.StoreSourceMatch> matches;
        using (var context = _contextFactory())
        {
            stores = await context.Store.AsNoTracking().Where(x => x.CountryCode == country.Code).ToDictionaryAsync(x => x.Id, cancellationToken);
            owners = (await context.Store.AsNoTracking().Where(x => x.SourceId != null).Select(x => new { x.Source, x.SourceId, x.Id }).ToListAsync(cancellationToken))
                .ToDictionary(x => (x.Source, Key(x.SourceId!)), x => x.Id);
            matches = await context.StoreSourceMatch.AsNoTracking().ToListAsync(cancellationToken);
            foreach (var match in matches)
            {
                owners[(match.Source, Key(match.SourceId))] = match.StoreId;
            }
        }

        _logger.LogInformation("{Country}: {Stores} existing stores, {Ids} known source ids", country.Code, stores.Count, owners.Count);

        var seen = new HashSet<(StoreSourceConstants, string)>();
        var claimed = new HashSet<Guid>();
        var pending = new List<MergedStore>();
        var plans = new List<Plan>();
        foreach (var store in merged)
        {
            foreach (var member in store.Members)
            {
                seen.Add((member.Source, Key(member.SourceId)));
            }

            var ownerIds = store.Members.Select(x => owners.TryGetValue((x.Source, Key(x.SourceId)), out var id) ? id : (Guid?)null).Where(x => x is not null).Select(x => x!.Value).Distinct().ToList();
            if (ownerIds.Count == 0)
            {
                pending.Add(store);
                continue;
            }

            var ownerId = ownerIds.FirstOrDefault(stores.ContainsKey);
            if (ownerId == Guid.Empty)
            {
                report.SkippedOtherCountry++;
                continue;
            }

            if (!claimed.Add(ownerId))
            {
                report.IdsHeldByAnotherStore++;
                continue;
            }

            report.FoundById++;
            plans.Add(new Plan(store, stores[ownerId]));
        }

        var grid = new SpatialGrid<DbEntity.Store>();
        foreach (var store in stores.Values.Where(x => !claimed.Contains(x.Id)))
        {
            grid.Add(store.Latitude, store.Longitude, store);
        }

        foreach (var store in pending)
        {
            var existing = grid.Near(store.Latitude, store.Longitude, StoreMatch.AreaSameNameMetres)
                .Where(x => !claimed.Contains(x.Item.Id))
                .FirstOrDefault(x => StoreMatch.IsSameStore(store.Name, store.Chain, x.Item.Name, x.Item.Chain, x.Metres, StoreMerger.IsArea(store.Primary) || IsArea(x.Item))).Item;
            if (existing is null)
            {
                plans.Add(new Plan(store, null));
                continue;
            }

            claimed.Add(existing.Id);
            if (existing.Source == StoreSourceConstants.User)
            {
                report.MatchedToUserStore++;
            }
            else
            {
                report.MatchedToImportedStore++;
            }

            plans.Add(new Plan(store, existing));
        }

        ReportDisappeared(country, stores.Values, matches, seen, states, report);

        foreach (var batch in plans.Chunk(_batchSize))
        {
            using var context = _contextFactory();
            foreach (var plan in batch)
            {
                Apply(context, plan, owners, report);
            }

            if (!dryRun)
            {
                await context.SaveChangesAsync(cancellationToken);
            }
        }

        return report;
    }

    private static void Apply(DataContext context, Plan plan, Dictionary<(StoreSourceConstants, string), Guid> owners, ImportReport report)
    {
        var merged = plan.Merged;
        var primary = merged.Primary;
        if (plan.Existing is null)
        {
            var store = new DbEntity.Store { Source = primary.Source, SourceId = primary.SourceId };
            Assign(store, merged);
            context.Store.Add(store);
            owners[(primary.Source, Key(primary.SourceId))] = store.Id;
            AttachIds(context, store, merged, owners, report, countAsAttached: false);
            report.Inserted++;
            return;
        }

        var existing = plan.Existing;
        context.Store.Attach(existing);
        var changed = false;
        var held = owners.TryGetValue((primary.Source, Key(primary.SourceId)), out var holder) && holder != existing.Id;
        if (held && existing.Source == StoreSourceConstants.Overture && primary.Source == StoreSourceConstants.OpenStreetMap)
        {
            // Another store already holds the OpenStreetMap id (it was imported on its own before the two sources were seen to be one shop), so this one cannot take it: (source, source_id) is unique.
            report.PromotionsBlocked++;
        }

        if (!held && existing.Source == StoreSourceConstants.Overture && primary.Source == StoreSourceConstants.OpenStreetMap)
        {
            // OpenStreetMap is the primary record when both sources have the store. The Overture id stays known through a match row.
            var overtureId = existing.SourceId!;
            var heldMatch = context.StoreSourceMatch.Local.FirstOrDefault(x => x.Source == primary.Source && Key(x.SourceId) == Key(primary.SourceId));
            var stored = heldMatch ?? context.StoreSourceMatch.FirstOrDefault(x => x.StoreId == existing.Id && x.Source == primary.Source && x.SourceId == primary.SourceId);
            if (stored is not null)
            {
                context.StoreSourceMatch.Remove(stored);
            }

            existing.Source = primary.Source;
            existing.SourceId = primary.SourceId;
            owners[(primary.Source, Key(primary.SourceId))] = existing.Id;
            context.StoreSourceMatch.Add(new DbEntity.StoreSourceMatch { StoreId = existing.Id, Source = StoreSourceConstants.Overture, SourceId = overtureId });
            report.PromotedToOpenStreetMap++;
            changed = true;
        }

        if (existing.Source != StoreSourceConstants.User)
        {
            changed |= Assign(existing, merged);
        }

        AttachIds(context, existing, merged, owners, report, countAsAttached: true);
        if (changed)
        {
            report.Updated++;
        }
        else
        {
            report.Unchanged++;
        }
    }

    /// <summary>Adds a match row for every member id no store holds yet. An id another store holds stays with that store.</summary>
    private static void AttachIds(DataContext context, DbEntity.Store store, MergedStore merged, Dictionary<(StoreSourceConstants, string), Guid> owners, ImportReport report, bool countAsAttached)
    {
        foreach (var member in merged.Members)
        {
            var key = (member.Source, Key(member.SourceId));
            if (owners.TryGetValue(key, out var owner))
            {
                if (owner != store.Id)
                {
                    report.IdsHeldByAnotherStore++;
                }

                continue;
            }

            context.StoreSourceMatch.Add(new DbEntity.StoreSourceMatch { StoreId = store.Id, Source = member.Source, SourceId = member.SourceId });
            owners[key] = store.Id;
            if (countAsAttached)
            {
                report.SourceIdsAttached++;
            }
        }
    }

    /// <summary>Copies the merged fields onto an imported store. Region is left alone: neither source gives it. True when anything changed.</summary>
    private static bool Assign(DbEntity.Store store, MergedStore merged)
    {
        var latitude = Math.Round(merged.Latitude, GeoDistance.CoordinateDecimals);
        var longitude = Math.Round(merged.Longitude, GeoDistance.CoordinateDecimals);
        var changed = store.Name != merged.Name
            || store.Chain != merged.Chain
            || Math.Abs(store.Latitude - latitude) > 1e-9
            || Math.Abs(store.Longitude - longitude) > 1e-9
            || store.City != merged.City
            || store.State != merged.State
            || store.Address != merged.Address
            || store.PostalCode != merged.PostalCode
            || store.CountryCode != merged.CountryCode;
        if (!changed)
        {
            return false;
        }

        store.Name = merged.Name;
        store.Chain = merged.Chain;
        store.Latitude = latitude;
        store.Longitude = longitude;
        store.City = merged.City;
        store.State = merged.State;
        store.Address = merged.Address;
        store.PostalCode = merged.PostalCode;
        store.CountryCode = merged.CountryCode;
        return true;
    }

    private void ReportDisappeared(CountryProfile country, IEnumerable<DbEntity.Store> stores, List<DbEntity.StoreSourceMatch> matches, HashSet<(StoreSourceConstants, string)> seen, IReadOnlyCollection<string>? states, ImportReport report)
    {
        var matchesByStore = matches.ToLookup(x => x.StoreId);
        foreach (var store in stores.Where(x => x.Source is StoreSourceConstants.OpenStreetMap or StoreSourceConstants.Overture))
        {
            if (states is not null && (store.State is null || !states.Contains(store.State)))
            {
                continue;
            }

            var ids = matchesByStore[store.Id].Select(x => (x.Source, Key(x.SourceId))).Append((store.Source, Key(store.SourceId!)));
            if (!ids.Any(seen.Contains))
            {
                report.Disappeared.Add($"{store.Id} {store.Source} {store.SourceId} \"{store.Name}\" {store.City}");
            }
        }

        if (report.Disappeared.Count > 0)
        {
            _logger.LogWarning("{Country}: {Count} imported stores were not returned by any source; they are kept. First ones: {Stores}", country.Code, report.Disappeared.Count, report.Disappeared.Take(20));
        }
    }

    private static bool IsArea(DbEntity.Store store)
        => store.Source == StoreSourceConstants.OpenStreetMap && store.SourceId is not null && !store.SourceId.StartsWith("node/", StringComparison.Ordinal);

    /// <summary>Source ids are compared without case, as the database's collation does.</summary>
    private static string Key(string sourceId) => sourceId.ToLowerInvariant();

    private sealed record Plan(MergedStore Merged, DbEntity.Store? Existing);
}
