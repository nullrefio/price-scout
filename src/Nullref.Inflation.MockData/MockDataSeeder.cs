namespace Nullref.Inflation.MockData;

public record MockSeedResult(int Users, int Stores, int Products, int Sessions, int Captures, int Observations);

/// <summary>
/// Writes the mock data beside whatever the database already holds. It owns only rows it can name: its contributors, everything of theirs, and its products. Stores are never removed.
/// </summary>
public static class MockDataSeeder
{
    private const string CurrencyCode = "USD";

    /// <summary>Not in the hasher's format, so no one can sign in as a mock user.</summary>
    private const string NoSignIn = "mock-no-sign-in";

    public static async Task<MockSeedResult> Seed(DataContext context, IReadOnlyList<MockStore> stores, DateTime today, Action<string>? progress = null)
    {
        var generator = new MockGenerator(stores);
        await using var transaction = context.Database.IsRelational() ? await context.Database.BeginTransactionAsync() : null;

        await RemoveRows(context, generator, progress);

        var storeIds = await EnsureStores(context, stores);
        await EnsureProducts(context);
        context.Contributor.AddRange(generator.Users.Select(x => new DbEntity.Contributor(x.Id) { SecretHash = NoSignIn }));
        await Save(context);

        var sessions = 0;
        var captures = 0;
        for (var u = 0; u < generator.Users.Count; u++)
        {
            foreach (var visit in generator.Visits(generator.Users[u], today))
            {
                Add(context, visit, storeIds[(visit.Store.Source, visit.Store.SourceId)]);
                sessions++;
                captures += visit.Scans.Count;
            }

            await Save(context);
            progress?.Invoke($"User {u + 1} of {generator.Users.Count}, {captures:N0} scans so far");
        }

        await Backdate(context, generator);
        if (transaction is not null)
        {
            await transaction.CommitAsync();
        }

        return new MockSeedResult(generator.Users.Count, stores.Count, MockCatalog.Products.Count, sessions, captures, captures);
    }

    public static async Task Remove(DataContext context, IReadOnlyList<MockStore> stores, Action<string>? progress = null)
    {
        await using var transaction = context.Database.IsRelational() ? await context.Database.BeginTransactionAsync() : null;
        await RemoveRows(context, new MockGenerator(stores), progress);
        if (transaction is not null)
        {
            await transaction.CommitAsync();
        }
    }

    private static async Task RemoveRows(DataContext context, MockGenerator generator, Action<string>? progress)
    {
        var ids = generator.Users.Select(x => x.Id).ToList();
        var existing = await context.Contributor.Where(x => ids.Contains(x.Id)).Select(x => x.Id).ToListAsync();
        for (var i = 0; i < existing.Count; i++)
        {
            var id = existing[i];
            context.PriceObservation.RemoveRange(await context.PriceObservation.Where(x => x.ContributorId == id).ToListAsync());
            await Save(context);
            context.Capture.RemoveRange(await context.Capture.Where(x => x.ContributorId == id).ToListAsync());
            await Save(context);
            context.ScanSession.RemoveRange(await context.ScanSession.Where(x => x.ContributorId == id).ToListAsync());
            await Save(context);
            context.Contributor.RemoveRange(await context.Contributor.Where(x => x.Id == id).ToListAsync());
            await Save(context);
            progress?.Invoke($"Removed earlier mock user {i + 1} of {existing.Count}");
        }

        // A mock product that a real person has since scanned stays.
        var productIds = MockCatalog.Products.Select(x => x.Id).ToList();
        context.Product.RemoveRange(await context.Product
            .Where(x => productIds.Contains(x.Id))
            .Where(x => !context.PriceObservation.Any(y => y.ProductId == x.Id) && !context.Capture.Any(y => y.MatchedProductId == x.Id) && !context.ShelfCode.Any(y => y.ProductId == x.Id))
            .ToListAsync());
        await Save(context);
    }

    private static async Task<Dictionary<(StoreSourceConstants, string), Guid>> EnsureStores(DataContext context, IReadOnlyList<MockStore> stores)
    {
        var ids = new Dictionary<(StoreSourceConstants, string), Guid>();
        foreach (var store in stores)
        {
            var id = await context.Store.Where(x => x.Source == store.Source && x.SourceId == store.SourceId).Select(x => (Guid?)x.Id).FirstOrDefaultAsync();
            if (id is null)
            {
                // Only on a database without the store import.
                var added = new DbEntity.Store
                {
                    Name = store.Name,
                    Chain = store.Chain,
                    Latitude = store.Latitude,
                    Longitude = store.Longitude,
                    CountryCode = "US",
                    State = store.State,
                    City = store.City,
                    Source = store.Source,
                    SourceId = store.SourceId,
                };
                context.Store.Add(added);
                id = added.Id;
            }

            ids[(store.Source, store.SourceId)] = id.Value;
        }

        await Save(context);
        return ids;
    }

    private static async Task EnsureProducts(DataContext context)
    {
        var ids = MockCatalog.Products.Select(x => x.Id).ToList();
        var kept = (await context.Product.Where(x => ids.Contains(x.Id)).Select(x => x.Id).ToListAsync()).ToHashSet();
        foreach (var product in MockCatalog.Products.Where(x => !kept.Contains(x.Id)))
        {
            var row = new DbEntity.Product
            {
                Gtin = Normalize(product.Barcode),
                Brand = product.Brand,
                NameRaw = product.Name,
                NameLanguage = "en",
                Quantity = product.Quantity,
                Unit = product.Unit,
            };
            context.Entry(row).Property(x => x.Id).CurrentValue = product.Id;
            context.Product.Add(row);
        }

        await Save(context);
    }

    private static void Add(DataContext context, MockVisit visit, Guid storeId)
    {
        var session = new DbEntity.ScanSession
        {
            ContributorId = visit.User.Id,
            StoreId = storeId,
            StartedAt = visit.Scans[0].ObservedAt,
            EndedAt = visit.Scans[^1].ObservedAt,
        };
        context.Entry(session).Property(x => x.Id).CurrentValue = visit.SessionId;
        context.ScanSession.Add(session);

        foreach (var scan in visit.Scans)
        {
            var product = scan.Product;
            var baseQuantity = product.Unit == UnitConstants.Piece ? scan.Quantity : scan.Quantity / 1000m;
            var unitPrice = Math.Round(scan.Price / baseQuantity, 2, MidpointRounding.AwayFromZero);

            var capture = new DbEntity.Capture
            {
                ContributorId = visit.User.Id,
                ClientCaptureId = scan.CaptureId,
                StoreId = storeId,
                ScanSessionId = visit.SessionId,
                ObservedAt = scan.ObservedAt,
                UtcOffsetMinutes = visit.UtcOffsetMinutes,
                Status = CaptureStatusConstants.Accepted,
                ProductBarcode = product.Barcode,
                ProductGtin = Normalize(product.Barcode),
                Price = scan.Price,
                CurrencyCode = CurrencyCode,
                PriceType = scan.PriceType,
                NameRaw = product.Name,
                Brand = product.Brand,
                Quantity = scan.Quantity,
                Unit = product.Unit,
                UnitPriceLabel = unitPrice,
                MatchedProductId = product.Id,
                ProcessedAt = scan.ObservedAt,
                Attempts = 1,
            };
            context.Entry(capture).Property(x => x.Id).CurrentValue = scan.CaptureId;
            context.Capture.Add(capture);

            var observation = new DbEntity.PriceObservation
            {
                CaptureId = scan.CaptureId,
                ProductId = product.Id,
                StoreId = storeId,
                ContributorId = visit.User.Id,
                ObservedAt = scan.ObservedAt,
                Price = scan.Price,
                CurrencyCode = CurrencyCode,
                PriceType = scan.PriceType,
                Quantity = scan.Quantity,
                Unit = product.Unit,
                UnitPriceLabel = unitPrice,
            };
            context.Entry(observation).Property(x => x.Id).CurrentValue = scan.ObservationId;
            context.PriceObservation.Add(observation);
        }
    }

    private static string Normalize(string barcode) => Gtin.TryNormalize(barcode, out var gtin) ? gtin : throw new InvalidOperationException($"Not a barcode: {barcode}");

    /// <summary>The context stamps the creation time from the clock, which would make two years of scans and every registration look like today on the dashboard.</summary>
    private static async Task Backdate(DataContext context, MockGenerator generator)
    {
        if (!context.Database.IsRelational())
        {
            return;
        }

        var ids = generator.Users.Select(x => x.Id).ToArray();
        await context.Database.ExecuteSqlAsync($"update capture set created_timestamp = observed_at where contributor_id = any({ids})");
        await context.Database.ExecuteSqlAsync($"update price_observation set created_timestamp = observed_at where contributor_id = any({ids})");
        await context.Database.ExecuteSqlAsync($"update scan_session set created_timestamp = started_at where contributor_id = any({ids})");
        await context.Database.ExecuteSqlAsync($"update contributor c set created_timestamp = (select min(s.started_at) from scan_session s where s.contributor_id = c.id) where c.id = any({ids})");
    }

    private static async Task Save(DataContext context)
    {
        await context.SaveChangesAsync();
        context.ChangeTracker.Clear();
    }
}
