using Nullref.Inflation.AdminServices.Features.Statistics.Models;
using Nullref.Inflation.AdminServices.Features.Statistics.Utilities;

namespace Nullref.Inflation.AdminServices.Features.Statistics.Services;

public interface IStatisticsService
{
    [QueryMethod]
    Task<SummaryModel> GetSummary(StatisticsQueryModel query);

    [QueryMethod]
    Task<ActivityModel> GetActivity(StatisticsQueryModel query);

    [QueryMethod]
    Task<BreakdownModel> GetBreakdown(StatisticsQueryModel query);

    [QueryMethod]
    Task<PipelineModel> GetPipeline(StatisticsQueryModel query);

    [QueryMethod]
    Task<CatalogStatsModel> GetCatalog();

    [QueryMethod]
    Task<AiUsageModel> GetAi(StatisticsQueryModel query);

    [QueryMethod]
    Task<RecentCapturesModel> GetRecentCaptures();

    [QueryMethod]
    Task<SessionStatsModel> GetSessions(StatisticsQueryModel query);

    [QueryMethod]
    Task<ListItemsModel<ProductActivityModel>> GetProducts(ProductSearchQueryModel query);
}

/// <summary>
/// The numbers of the admin dashboard, over every contributor's rows: only the admin routes may reach it. Every figure is counted or grouped by the database; no table is loaded. Days are UTC.
/// </summary>
[ScopedLifetime]
public class StatisticsService : ServiceBase, IStatisticsService
{
    public const int TopCount = 10;
    public const int TopRegionCount = 20;
    public const int TopProductCount = 20;
    public const int RecentCaptureCount = 100;

    public StatisticsService(IServiceConfiguration serviceConfiguration)
        : base(serviceConfiguration)
    {
    }

    public async Task<SummaryModel> GetSummary(StatisticsQueryModel query)
    {
        query.Validate();

        var now = CurrentDate;
        var period = StatisticsPeriod.Create(now, query.Days);
        var captures = _context.Capture.AsNoTracking();
        var waiting = captures.Where(x => x.Status == CaptureStatusConstants.NeedsReview || x.Status == CaptureStatusConstants.AwaitingVerification);
        var pending = captures.Where(x => x.Status == CaptureStatusConstants.Pending);
        var oldestReview = await waiting.MinAsync(x => (DateTime?)x.CreatedTimestamp);
        var oldestPending = await pending.MinAsync(x => (DateTime?)x.CreatedTimestamp);

        return new SummaryModel
        {
            AsOf = now.ToLocalDateTime(),
            Registrations = await Registrations(period.Today),
            Captures = await Metric(captures.Select(x => x.CreatedTimestamp), period),
            Products = await Metric(_context.Product.Select(x => x.CreatedTimestamp), period),
            Observations = await Metric(_context.PriceObservation.Select(x => x.ObservedAt), period),
            Stores = await Metric(_context.Store.Select(x => x.CreatedTimestamp), period),
            UserStores = await Metric(_context.Store.Where(x => x.Source == StoreSourceConstants.User).Select(x => x.CreatedTimestamp), period),
            Sessions = await Metric(_context.ScanSession.Select(x => x.StartedAt), period),
            ActiveContributors = await ActiveContributors(period.From, period.To),
            PreviousActiveContributors = period.PreviousFrom is null ? null : await ActiveContributors(period.PreviousFrom, period.From!.Value),
            AwaitingReview = await waiting.CountAsync(),
            Pending = await pending.CountAsync(),
            OldestAwaitingReview = oldestReview?.ToLocalDateTime(),
            OldestPending = oldestPending?.ToLocalDateTime(),
        };
    }

    public async Task<ActivityModel> GetActivity(StatisticsQueryModel query)
    {
        query.Validate();

        var period = StatisticsPeriod.Create(CurrentDate, query.Days);

        // Also the floor of "everything": an observation's time comes from the device, and one far in the past must not make thousands of empty days.
        var floor = period.From ?? period.Today.AddDays(1 - StatisticsQueryModel.MaxDays);
        var to = period.To;

        var registrations = await CountByDay(_context.Contributor.Select(x => x.CreatedTimestamp), floor, to);
        var products = await CountByDay(_context.Product.Select(x => x.CreatedTimestamp), floor, to);
        var observations = await CountByDay(_context.PriceObservation.Select(x => x.ObservedAt), floor, to);
        var userStores = await CountByDay(_context.Store.Where(x => x.Source == StoreSourceConstants.User).Select(x => x.CreatedTimestamp), floor, to);
        var sessions = await CountByDay(_context.ScanSession.Select(x => x.StartedAt), floor, to);
        var captures = (await _context.Capture.AsNoTracking()
                .Where(x => x.CreatedTimestamp >= floor && x.CreatedTimestamp < to)
                .GroupBy(x => new { Day = x.CreatedTimestamp.Date, x.Status })
                .Select(x => new { x.Key.Day, x.Key.Status, Count = x.Count() })
                .ToListAsync())
            .ToDictionary(x => (x.Day.Date, x.Status), x => x.Count);

        var start = period.From ?? registrations.Keys
            .Concat(products.Keys)
            .Concat(observations.Keys)
            .Concat(userStores.Keys)
            .Concat(sessions.Keys)
            .Concat(captures.Keys.Select(x => x.Item1))
            .DefaultIfEmpty(to)
            .Min();

        var items = new List<DailyActivityModel>();
        for (var day = start.Date; day < to.Date; day = day.AddDays(1))
        {
            items.Add(new DailyActivityModel
            {
                Date = new LocalDate(day.Year, day.Month, day.Day),
                Registrations = registrations.GetValueOrDefault(day),
                CapturesAccepted = captures.GetValueOrDefault((day, CaptureStatusConstants.Accepted)),
                CapturesNeedsReview = captures.GetValueOrDefault((day, CaptureStatusConstants.NeedsReview)) + captures.GetValueOrDefault((day, CaptureStatusConstants.AwaitingVerification)),
                CapturesRejected = captures.GetValueOrDefault((day, CaptureStatusConstants.Rejected)),
                CapturesPending = captures.GetValueOrDefault((day, CaptureStatusConstants.Pending)),
                Products = products.GetValueOrDefault(day),
                Observations = observations.GetValueOrDefault(day),
                UserStores = userStores.GetValueOrDefault(day),
                Sessions = sessions.GetValueOrDefault(day),
            });
        }

        return new ActivityModel { Items = items };
    }

    public async Task<BreakdownModel> GetBreakdown(StatisticsQueryModel query)
    {
        query.Validate();

        var period = StatisticsPeriod.Create(CurrentDate, query.Days);
        var from = period.From;
        var to = period.To;
        var observations = _context.PriceObservation.AsNoTracking()
            .Where(x => x.ObservedAt < to)
            .WhereIf(from is not null, x => x.ObservedAt >= from);

        var byCountry = await observations
            .GroupBy(x => x.Store.CountryCode)
            .Select(x => new { CountryCode = x.Key, Observations = x.Count(), Stores = x.Select(y => y.StoreId).Distinct().Count(), Contributors = x.Select(y => y.ContributorId).Distinct().Count() })
            .OrderByDescending(x => x.Observations).ThenBy(x => x.CountryCode)
            .ToListAsync();
        var byRegion = await observations
            .GroupBy(x => new { x.Store.CountryCode, Name = x.Store.Region })
            .Select(x => new { x.Key.CountryCode, x.Key.Name, Observations = x.Count(), Stores = x.Select(y => y.StoreId).Distinct().Count(), Contributors = x.Select(y => y.ContributorId).Distinct().Count() })
            .OrderByDescending(x => x.Observations).ThenBy(x => x.CountryCode).ThenBy(x => x.Name)
            .Take(TopRegionCount)
            .ToListAsync();
        var byCity = await observations
            .GroupBy(x => new { x.Store.CountryCode, Name = x.Store.City })
            .Select(x => new { x.Key.CountryCode, x.Key.Name, Observations = x.Count(), Stores = x.Select(y => y.StoreId).Distinct().Count(), Contributors = x.Select(y => y.ContributorId).Distinct().Count() })
            .OrderByDescending(x => x.Observations).ThenBy(x => x.CountryCode).ThenBy(x => x.Name)
            .Take(TopRegionCount)
            .ToListAsync();
        var byCurrency = await observations.GroupBy(x => x.CurrencyCode).Select(x => new { x.Key, Count = x.Count() }).ToListAsync();
        var byPriceType = await observations.GroupBy(x => x.PriceType).Select(x => new { x.Key, Count = x.Count() }).ToListAsync();

        return new BreakdownModel
        {
            ByCountry = byCountry.Select(x => new GeoCountModel { CountryCode = x.CountryCode, Observations = x.Observations, Stores = x.Stores, Contributors = x.Contributors }).ToList(),
            ByRegion = byRegion.Select(x => new GeoCountModel { CountryCode = x.CountryCode, Name = x.Name, Observations = x.Observations, Stores = x.Stores, Contributors = x.Contributors }).ToList(),
            ByCity = byCity.Select(x => new GeoCountModel { CountryCode = x.CountryCode, Name = x.Name, Observations = x.Observations, Stores = x.Stores, Contributors = x.Contributors }).ToList(),
            ByCurrency = Counts(byCurrency.Select(x => (x.Key, x.Count))),
            ByPriceType = Counts(byPriceType.Select(x => (x.Key.ToString(), x.Count))),
            TopStores = await TopStores(observations),
            TopContributors = await TopContributors(from, to),
        };
    }

    public async Task<PipelineModel> GetPipeline(StatisticsQueryModel query)
    {
        query.Validate();

        var now = CurrentDate;
        var period = StatisticsPeriod.Create(now, query.Days);
        var from = period.From;
        var to = period.To;
        var all = _context.Capture.AsNoTracking();
        var inRange = all.Where(x => x.CreatedTimestamp < to).WhereIf(from is not null, x => x.CreatedTimestamp >= from);
        var waiting = all.Where(x => x.Status == CaptureStatusConstants.NeedsReview || x.Status == CaptureStatusConstants.AwaitingVerification);

        var dayAgo = now.AddDays(-1);
        var weekAgo = now.AddDays(-7);
        var monthAgo = now.AddDays(-30);

        var reasons = await CountReasons(waiting);

        return new PipelineModel
        {
            InRange = (await CountByStatus(inRange)).ToStatusCountsModel(),
            AllTime = (await CountByStatus(all)).ToStatusCountsModel(),
            ReviewAge = new ReviewAgeModel
            {
                UnderOneDay = await waiting.CountAsync(x => x.CreatedTimestamp >= dayAgo),
                OneToSevenDays = await waiting.CountAsync(x => x.CreatedTimestamp < dayAgo && x.CreatedTimestamp >= weekAgo),
                SevenToThirtyDays = await waiting.CountAsync(x => x.CreatedTimestamp < weekAgo && x.CreatedTimestamp >= monthAgo),
                OverThirtyDays = await waiting.CountAsync(x => x.CreatedTimestamp < monthAgo),
            },
            ReviewReasons = Counts(reasons.GroupBy(x => ReasonText.Generalize(x.Reason)).Select(x => (x.Key, x.Sum(y => y.Count)))),
            Reading = new ReadingStatsModel
            {
                ReadByClaude = await inRange.CountAsync(x => x.Extraction != null),
                PhotoNotRead = await inRange.CountAsync(x => x.Extraction == null && x.PhotoPath != null),
                WithoutPhoto = await inRange.CountAsync(x => x.Extraction == null && x.PhotoPath == null),
                WithShelfCode = await inRange.CountAsync(x => x.ScannedBarcode != null),
                WithProductBarcode = await inRange.CountAsync(x => x.ProductBarcode != null),
                WithBothBarcodes = await inRange.CountAsync(x => x.ScannedBarcode != null && x.ProductBarcode != null),
                Retried = await inRange.CountAsync(x => x.Attempts > 1),
            },
            Metadata = await CaptureMetadata(inRange),
        };
    }

    private static async Task<CaptureMetadataModel> CaptureMetadata(IQueryable<DbEntity.Capture> inRange)
    {
        var byMode = await inRange.Where(x => x.PhotoPath != null)
            .GroupBy(x => x.UploadMode ?? string.Empty)
            .Select(x => new { x.Key, Count = x.Count() })
            .ToListAsync();

        return new CaptureMetadataModel
        {
            ByUploadMode = Counts(byMode.Select(x => (x.Key.Length == 0 ? "Not reported" : x.Key, x.Count))),
            WithUploadSize = await inRange.CountAsync(x => x.UploadedBytes != null),
            AverageUploadedBytes = await inRange.AverageAsync(x => (double?)x.UploadedBytes) ?? 0,
            AverageStoredBytes = await inRange.AverageAsync(x => (double?)x.StoredBytes) ?? 0,
            AutoVerify = await inRange.CountAsync(x => x.AutoVerify),
            VerifiedAutomatically = await inRange.CountAsync(x => x.VerifiedAutomatically),
            BarcodesDiffered = await inRange.CountAsync(x => x.BarcodesDiffered),
            WithDetectedBarcodes = await inRange.CountAsync(x => x.DetectedBarcodes != null),
            WithDeposit = await inRange.CountAsync(x => x.DepositAmount != null),
            WithMatchedProduct = await inRange.CountAsync(x => x.MatchedProductId != null),
        };
    }

    public async Task<AiUsageModel> GetAi(StatisticsQueryModel query)
    {
        query.Validate();

        var period = StatisticsPeriod.Create(CurrentDate, query.Days);
        var from = period.From;
        var to = period.To;
        var calls = _context.AiCall.AsNoTracking()
            .Where(x => x.StartedAt < to)
            .WhereIf(from is not null, x => x.StartedAt >= from);

        var total = await calls
            .GroupBy(x => 1)
            .Select(x => new
            {
                Calls = x.Count(),
                Unsuccessful = x.Count(y => y.Outcome != AiCallOutcomeConstants.Succeeded),
                Input = x.Sum(y => (long?)y.InputTokens) ?? 0,
                Output = x.Sum(y => (long?)y.OutputTokens) ?? 0,
                Reasoning = x.Sum(y => (long?)y.ReasoningTokens) ?? 0,
                CacheRead = x.Sum(y => (long?)y.CacheReadTokens) ?? 0,
                Cost = x.Sum(y => y.CostUsd) ?? 0m,
                WithCost = x.Count(y => y.CostUsd != null),
                Duration = x.Average(y => (double)y.DurationMs),
                Image = x.Sum(y => (long)y.ImageBytes),
            })
            .FirstOrDefaultAsync();

        var byModel = await calls
            .GroupBy(x => new { x.Provider, x.Model })
            .Select(x => new
            {
                x.Key.Provider,
                x.Key.Model,
                Calls = x.Count(),
                Unsuccessful = x.Count(y => y.Outcome != AiCallOutcomeConstants.Succeeded),
                Input = x.Sum(y => (long?)y.InputTokens) ?? 0,
                Output = x.Sum(y => (long?)y.OutputTokens) ?? 0,
                Cost = x.Sum(y => y.CostUsd) ?? 0m,
                WithCost = x.Count(y => y.CostUsd != null),
                Duration = x.Average(y => (double)y.DurationMs),
            })
            .ToListAsync();
        var byOperation = await calls.GroupBy(x => x.Operation).Select(x => new { x.Key, Count = x.Count() }).ToListAsync();
        var byOutcome = await calls.GroupBy(x => x.Outcome).Select(x => new { x.Key, Count = x.Count() }).ToListAsync();
        var daily = await calls
            .GroupBy(x => x.StartedAt.Date)
            .Select(x => new { Day = x.Key, Calls = x.Count(), Cost = x.Sum(y => y.CostUsd) ?? 0m, Tokens = (x.Sum(y => (long?)y.InputTokens) ?? 0) + (x.Sum(y => (long?)y.OutputTokens) ?? 0) })
            .ToListAsync();
        var photos = await calls.Where(x => x.ClientRequestId != null).Select(x => x.ClientRequestId).Distinct().CountAsync();

        return new AiUsageModel
        {
            Calls = total?.Calls ?? 0,
            Unsuccessful = total?.Unsuccessful ?? 0,
            Photos = photos,
            InputTokens = total?.Input ?? 0,
            OutputTokens = total?.Output ?? 0,
            ReasoningTokens = total?.Reasoning ?? 0,
            CacheReadTokens = total?.CacheRead ?? 0,
            ReportedCostUsd = total?.Cost ?? 0,
            CallsWithCost = total?.WithCost ?? 0,
            AverageDurationMs = total?.Duration ?? 0,
            ImageBytes = total?.Image ?? 0,
            TopUploaders = await TopUploaders(from, to),
            ByModel = byModel
                .OrderByDescending(x => x.Calls).ThenBy(x => x.Provider, StringComparer.Ordinal).ThenBy(x => x.Model, StringComparer.Ordinal)
                .Select(x => new AiModelUsageModel
                {
                    Provider = x.Provider,
                    Model = x.Model,
                    Calls = x.Calls,
                    Unsuccessful = x.Unsuccessful,
                    InputTokens = x.Input,
                    OutputTokens = x.Output,
                    ReportedCostUsd = x.Cost,
                    CallsWithCost = x.WithCost,
                    AverageDurationMs = x.Duration,
                }).ToList(),
            ByOperation = Counts(byOperation.Select(x => (x.Key.ToString(), x.Count))),
            ByOutcome = Counts(byOutcome.Select(x => (x.Key.ToString(), x.Count))),
            Daily = daily.OrderBy(x => x.Day).Select(x => new AiDailyUsageModel
            {
                Date = new LocalDate(x.Day.Year, x.Day.Month, x.Day.Day),
                Calls = x.Calls,
                ReportedCostUsd = x.Cost,
                Tokens = x.Tokens,
            }).ToList(),
        };
    }

    public async Task<CatalogStatsModel> GetCatalog()
    {
        var products = _context.Product.AsNoTracking();
        var links = _context.ShelfCode.AsNoTracking();
        var stores = _context.Store.AsNoTracking();

        var byUnit = await products.GroupBy(x => x.Unit).Select(x => new { x.Key, Count = x.Count() }).ToListAsync();
        var bySource = await stores.GroupBy(x => x.Source).Select(x => new { x.Key, Count = x.Count() }).ToListAsync();
        var byCountry = await stores.GroupBy(x => x.CountryCode).Select(x => new { x.Key, Count = x.Count() }).ToListAsync();
        var byLanguage = await products.GroupBy(x => x.NameLanguage).Select(x => new { x.Key, Count = x.Count() }).ToListAsync();
        var bridges = _context.CodeBridge.AsNoTracking();
        var bridgesBySource = await bridges.GroupBy(x => x.Source).Select(x => new { x.Key, Count = x.Count() }).ToListAsync();
        var evidence = _context.TagBarcodeEvidence.AsNoTracking();

        return new CatalogStatsModel
        {
            Products = new ProductStatsModel
            {
                Total = await products.CountAsync(),
                WithoutPrice = await products.CountAsync(x => !x.PriceObservationList.Any()),
                WithoutBrand = await products.CountAsync(x => x.Brand == null),
                WithoutEnglishName = await products.CountAsync(x => x.NameEn == null),
                WithGrade = await products.CountAsync(x => x.Grade != null),
                MachineTranslatedNames = await products.CountAsync(x => x.NameEnIsMachine),
                ByNameLanguage = Counts(byLanguage.Select(x => (x.Key ?? "Not reported", x.Count))),
                ByUnit = Counts(byUnit.Select(x => (x.Key.ToString(), x.Count))),
            },
            ShelfCodes = new ShelfCodeStatsModel
            {
                Total = await links.CountAsync(),
                ChainScoped = await links.CountAsync(x => x.StoreId == null),
                StoreScoped = await links.CountAsync(x => x.StoreId != null),
                Confirmations = await links.SumAsync(x => x.ConfirmationCount),
                ConfirmedOnce = await links.CountAsync(x => x.ConfirmationCount <= 1),
            },
            Stores = new StoreStatsModel
            {
                Total = await stores.CountAsync(),
                WithoutChain = await stores.CountAsync(x => x.Chain == null),
                WithoutCoordinates = await stores.CountAsync(x => x.Latitude == 0 && x.Longitude == 0),
                WithoutRegion = await stores.CountAsync(x => x.Region == null),
                WithoutAddress = await stores.CountAsync(x => x.Address == null),
                WithoutPostalCode = await stores.CountAsync(x => x.PostalCode == null),
                Scanned = await stores.CountAsync(x => x.ScanCount > 0),
                Scans = await stores.SumAsync(x => (long)x.ScanCount),
                WithoutPrice = await stores.CountAsync(x => !x.PriceObservationList.Any()),
                SourceMatches = await _context.StoreSourceMatch.CountAsync(),
                BySource = Counts(bySource.Select(x => (x.Key.ToString(), x.Count))),
                ByCountry = Counts(byCountry.Select(x => (x.Key, x.Count))),
            },
            CapturesWithPhoto = await _context.Capture.CountAsync(x => x.PhotoPath != null),
            CodeLookup = new CodeLookupStatsModel
            {
                Bridges = await bridges.CountAsync(),
                BridgesWithGtin = await bridges.CountAsync(x => x.Gtin != null),
                BridgesBySource = Counts(bridgesBySource.Select(x => (x.Key.ToString(), x.Count))),
                EvidenceScopes = await evidence.CountAsync(),
                TrustedScopes = await evidence.CountAsync(x => x.TrustedAt != null),
                EvidenceMatches = await evidence.SumAsync(x => x.Matches),
                EvidenceMismatches = await evidence.SumAsync(x => x.Mismatches),
            },
        };
    }

    public async Task<ListItemsModel<ProductActivityModel>> GetProducts(ProductSearchQueryModel query)
    {
        query.Validate();

        var items = await _context.Product.AsNoTracking()
            .WhereContainsCi(_context.Database, query.Search, x => x.NameRaw, x => x.NameEn, x => x.Brand, x => x.Gtin)
            .Select(x => new { x.Id, x.Gtin, x.NameRaw, x.Brand, Observations = x.PriceObservationList.Count() })
            .OrderByDescending(x => x.Observations).ThenBy(x => x.NameRaw).ThenBy(x => x.Id)
            .Take(TopProductCount)
            .ToListAsync();

        return new ListItemsModel<ProductActivityModel>
        {
            Items = items.Select(x => new ProductActivityModel { ProductId = x.Id, Gtin = x.Gtin, Name = x.NameRaw, Brand = x.Brand, Observations = x.Observations }).ToList(),
        };
    }

    public async Task<RecentCapturesModel> GetRecentCaptures()
    {
        var rows = await _context.Capture.AsNoTracking()
            .OrderByDescending(x => x.CreatedTimestamp).ThenBy(x => x.Id)
            .Take(RecentCaptureCount)
            .Select(x => new
            {
                x.Id,
                x.ClientCaptureId,
                x.CreatedTimestamp,
                x.ContributorId,
                Blocked = x.Contributor.IsBlocked,
                StoreName = x.Store.Name,
                x.Store.Chain,
                x.Store.City,
                x.Store.CountryCode,
                x.Status,
                x.UploadMode,
                x.Attempts,
                x.UploadedBytes,
                x.StoredBytes,
                x.ScannedBarcode,
                x.ProductGtin,
                x.DetectedBarcodes,
                x.Extraction,
                x.NameRaw,
                x.Price,
                x.CurrencyCode,
            })
            .ToListAsync();

        var ids = rows.Select(x => x.Id).ToList();
        var clientIds = rows.Select(x => x.ClientCaptureId).ToList();
        var calls = await _context.AiCall.AsNoTracking()
            .Where(x => (x.CaptureId != null && ids.Contains(x.CaptureId.Value)) || (x.ClientRequestId != null && clientIds.Contains(x.ClientRequestId.Value)))
            .OrderBy(x => x.StartedAt)
            .Select(x => new { x.CaptureId, x.ClientRequestId, x.Provider, x.Model, x.Outcome, x.CostUsd, x.InputTokens, x.OutputTokens, x.DurationMs, x.ImageBytes, x.ImageWidth, x.ImageHeight })
            .ToListAsync();

        var items = new List<RecentCaptureModel>();
        var callsWithCost = 0;

        foreach (var x in rows)
        {
            // A call names its capture, or only the id the phone gave the photo (a shelf read has no capture yet).
            var own = calls.Where(y => y.CaptureId == x.Id || (y.CaptureId is null && y.ClientRequestId == x.ClientCaptureId)).ToList();
            var first = own.FirstOrDefault();
            var priced = own.Where(y => y.CostUsd != null).ToList();
            var failed = own.FirstOrDefault(y => y.Outcome != AiCallOutcomeConstants.Succeeded);
            callsWithCost += priced.Count;

            items.Add(new RecentCaptureModel
            {
                CaptureId = x.Id,
                ReceivedAt = x.CreatedTimestamp.ToLocalDateTime(),
                ContributorId = x.ContributorId,
                IsBlocked = x.Blocked,
                StoreName = x.StoreName,
                Chain = x.Chain,
                City = x.City,
                CountryCode = x.CountryCode,
                Status = x.Status.ToString(),
                UploadMode = x.UploadMode,
                Attempts = x.Attempts,
                HasPhoto = x.UploadedBytes != null,
                UploadedBytes = x.UploadedBytes,
                StoredBytes = x.StoredBytes,
                ImageBytes = first?.ImageBytes,
                ImageWidth = first?.ImageWidth,
                ImageHeight = first?.ImageHeight,
                ScannedBarcode = x.ScannedBarcode,
                ProductGtin = x.ProductGtin,
                DetectedBarcodes = x.DetectedBarcodes?.Count ?? 0,
                PrintedBarcodes = x.Extraction?.PrintedBarcodes?.Count ?? 0,
                ShelfCodes = x.Extraction?.ShelfCodes?.Count ?? 0,
                ProductName = x.NameRaw ?? x.Extraction?.NameRaw,
                Price = x.Price ?? x.Extraction?.Price,
                CurrencyCode = x.CurrencyCode ?? x.Extraction?.CurrencyCode,
                AiCalls = own.Count,
                AiModel = first is null ? null : $"{first.Provider} / {first.Model}",
                ReportedCostUsd = priced.Count == 0 ? null : priced.Sum(y => y.CostUsd),
                InputTokens = own.Any(y => y.InputTokens != null) ? own.Sum(y => (long)(y.InputTokens ?? 0)) : null,
                OutputTokens = own.Any(y => y.OutputTokens != null) ? own.Sum(y => (long)(y.OutputTokens ?? 0)) : null,
                AiDurationMs = own.Count == 0 ? null : own.Sum(y => y.DurationMs),
                AiOutcome = first is null ? null : (failed ?? first).Outcome.ToString(),
            });
        }

        return new RecentCapturesModel
        {
            Count = items.Count,
            Photos = items.Count(x => x.HasPhoto),
            UploadedBytes = items.Sum(x => (long)(x.UploadedBytes ?? 0)),
            StoredBytes = items.Sum(x => (long)(x.StoredBytes ?? 0)),
            AiCalls = items.Sum(x => x.AiCalls),
            ReportedCostUsd = items.Sum(x => x.ReportedCostUsd ?? 0),
            CallsWithCost = callsWithCost,
            Contributors = items.Select(x => x.ContributorId).Distinct().Count(),
            Items = items,
        };
    }

    public async Task<SessionStatsModel> GetSessions(StatisticsQueryModel query)
    {
        query.Validate();

        var period = StatisticsPeriod.Create(CurrentDate, query.Days);
        var from = period.From;
        var to = period.To;
        var sessions = _context.ScanSession.AsNoTracking()
            .Where(x => x.StartedAt < to)
            .WhereIf(from is not null, x => x.StartedAt >= from);
        var captures = _context.Capture.AsNoTracking()
            .Where(x => x.ScanSession != null && x.ScanSession.StartedAt < to)
            .WhereIf(from is not null, x => x.ScanSession!.StartedAt >= from);

        // How many sessions have 1 scan, 2 scans and so on; then the same for their length in whole seconds.
        var scanTable = (await captures
                .GroupBy(x => x.ScanSessionId)
                .Select(x => new { Scans = x.Count() })
                .GroupBy(x => x.Scans)
                .Select(x => new { x.Key, Count = x.Count() })
                .ToListAsync())
            .Select(x => (Value: x.Key, x.Count))
            .ToList();
        var durationTable = (await sessions
                .Where(x => x.EndedAt > x.StartedAt)
                .GroupBy(x => (int)(x.EndedAt - x.StartedAt).TotalSeconds)
                .Select(x => new { x.Key, Count = x.Count() })
                .ToListAsync())
            .Select(x => (Value: x.Key, x.Count))
            .ToList();
        var total = await sessions.CountAsync();
        var instant = total - durationTable.Sum(x => x.Count);

        return new SessionStatsModel
        {
            Total = total,
            Contributors = await sessions.Select(x => x.ContributorId).Distinct().CountAsync(),
            Scans = scanTable.Sum(x => x.Value * x.Count),
            SingleScan = scanTable.Where(x => x.Value == 1).Sum(x => x.Count),
            AverageScans = Frequencies.Average(scanTable),
            MedianScans = Frequencies.Median(scanTable),
            AverageDurationSeconds = Frequencies.Average(durationTable),
            MedianDurationSeconds = Frequencies.Median(durationTable),
            CapturesWithoutSession = await _context.Capture.AsNoTracking()
                .Where(x => x.ScanSessionId == null && x.CreatedTimestamp < to)
                .WhereIf(from is not null, x => x.CreatedTimestamp >= from)
                .CountAsync(),
            ByScanCount = Frequencies.Buckets(scanTable, ("1", 1), ("2 to 5", 5), ("6 to 10", 10), ("11 to 20", 20), ("21 or more", int.MaxValue)),
            ByDuration = Frequencies.Buckets([(0, instant), .. durationTable], ("Single moment", 0), ("Under 5 min", 299), ("5 to 15 min", 899), ("15 to 30 min", 1799), ("30 min or more", int.MaxValue)),
            TopStores = await TopSessionStores(sessions, captures),
        };
    }

    private async Task<List<SessionStoreModel>> TopSessionStores(IQueryable<DbEntity.ScanSession> sessions, IQueryable<DbEntity.Capture> captures)
    {
        var top = await sessions
            .GroupBy(x => x.StoreId)
            .Select(x => new { StoreId = x.Key, Sessions = x.Count() })
            .OrderByDescending(x => x.Sessions).ThenBy(x => x.StoreId)
            .Take(TopCount)
            .ToListAsync();

        var ids = top.Select(x => x.StoreId).ToList();
        var stores = await _context.Store.AsNoTracking().Where(x => ids.Contains(x.Id)).ToDictionaryAsync(x => x.Id);
        var scans = await captures
            .Where(x => ids.Contains(x.ScanSession!.StoreId))
            .GroupBy(x => x.ScanSession!.StoreId)
            .Select(x => new { x.Key, Count = x.Count() })
            .ToDictionaryAsync(x => x.Key, x => x.Count);

        return top.Select(x => new SessionStoreModel
        {
            StoreId = x.StoreId,
            Name = stores[x.StoreId].Name,
            Chain = stores[x.StoreId].Chain,
            City = stores[x.StoreId].City,
            CountryCode = stores[x.StoreId].CountryCode,
            Sessions = x.Sessions,
            Scans = scans.GetValueOrDefault(x.StoreId),
        }).ToList();
    }

    private async Task<List<UploadLeaderModel>> TopUploaders(DateTime? from, DateTime to)
    {
        var top = await _context.Capture.AsNoTracking()
            .Where(x => x.UploadedBytes != null && x.CreatedTimestamp < to)
            .WhereIf(from is not null, x => x.CreatedTimestamp >= from)
            .GroupBy(x => x.ContributorId)
            .Select(x => new
            {
                ContributorId = x.Key,
                Images = x.Count(),
                Uploaded = x.Sum(y => (long)y.UploadedBytes!.Value),
                Stored = x.Sum(y => (long?)y.StoredBytes) ?? 0,
            })
            .OrderByDescending(x => x.Uploaded).ThenBy(x => x.ContributorId)
            .Take(TopCount)
            .ToListAsync();

        var ids = top.Select(x => x.ContributorId).ToList();
        var blocked = await _context.Contributor.AsNoTracking().Where(x => ids.Contains(x.Id) && x.IsBlocked).Select(x => x.Id).ToListAsync();

        return top.Select(x => new UploadLeaderModel
        {
            ContributorId = x.ContributorId,
            IsBlocked = blocked.Contains(x.ContributorId),
            Images = x.Images,
            UploadedBytes = x.Uploaded,
            StoredBytes = x.Stored,
        }).ToList();
    }

    private async Task<RegistrationStatsModel> Registrations(DateTime today)
    {
        var contributors = _context.Contributor.AsNoTracking();
        var tomorrow = today.AddDays(1);

        Task<int> Between(DateTime from, DateTime to) => contributors.CountAsync(x => x.CreatedTimestamp >= from && x.CreatedTimestamp < to);

        return new RegistrationStatsModel
        {
            Total = await contributors.CountAsync(),
            Blocked = await contributors.CountAsync(x => x.IsBlocked),
            Today = await Between(today, tomorrow),
            Yesterday = await Between(today.AddDays(-1), today),
            Last7Days = await Between(today.AddDays(-6), tomorrow),
            Previous7Days = await Between(today.AddDays(-13), today.AddDays(-6)),
            Last30Days = await Between(today.AddDays(-29), tomorrow),
            Previous30Days = await Between(today.AddDays(-59), today.AddDays(-29)),
        };
    }

    private static async Task<MetricModel> Metric(IQueryable<DateTime> stamps, StatisticsPeriod period)
    {
        var total = await stamps.CountAsync();
        if (period.From is not { } from)
        {
            return new MetricModel { Total = total, Current = total };
        }

        var to = period.To;
        var previousFrom = period.PreviousFrom!.Value;
        return new MetricModel
        {
            Total = total,
            Current = await stamps.CountAsync(x => x >= from && x < to),
            Previous = await stamps.CountAsync(x => x >= previousFrom && x < from),
        };
    }

    private Task<int> ActiveContributors(DateTime? from, DateTime to)
        => _context.Capture.AsNoTracking()
            .Where(x => x.CreatedTimestamp < to)
            .WhereIf(from is not null, x => x.CreatedTimestamp >= from)
            .Select(x => x.ContributorId)
            .Distinct()
            .CountAsync();

    private static async Task<Dictionary<DateTime, int>> CountByDay(IQueryable<DateTime> stamps, DateTime from, DateTime to)
        => (await stamps
                .Where(x => x >= from && x < to)
                .GroupBy(x => x.Date)
                .Select(x => new { Day = x.Key, Count = x.Count() })
                .ToListAsync())
            .ToDictionary(x => x.Day.Date, x => x.Count);

    private async Task<List<(string Reason, int Count)>> CountReasons(IQueryable<DbEntity.Capture> waiting)
    {
        // PostgreSQL unnests the text[] column and groups in the database. The in-memory provider of the tests cannot translate that, so it reads the lists and counts here.
        if (_context.Database.IsRelational())
        {
            var grouped = await waiting
                .SelectMany(x => x.ReviewReasons)
                .GroupBy(x => x)
                .Select(x => new { x.Key, Count = x.Count() })
                .ToListAsync();
            return grouped.Select(x => (x.Key, x.Count)).ToList();
        }

        var lists = await waiting.Select(x => x.ReviewReasons).ToListAsync();
        return lists.SelectMany(x => x).GroupBy(x => x).Select(x => (x.Key, x.Count())).ToList();
    }

    private static Task<Dictionary<CaptureStatusConstants, int>> CountByStatus(IQueryable<DbEntity.Capture> captures)
        => captures
            .GroupBy(x => x.Status)
            .Select(x => new { x.Key, Count = x.Count() })
            .ToDictionaryAsync(x => x.Key, x => x.Count);

    private static List<CountModel> Counts(IEnumerable<(string Label, int Count)> counts)
        => counts
            .OrderByDescending(x => x.Count).ThenBy(x => x.Label, StringComparer.Ordinal)
            .Select(x => new CountModel { Label = x.Label, Count = x.Count })
            .ToList();

    private async Task<List<TopStoreModel>> TopStores(IQueryable<DbEntity.PriceObservation> observations)
    {
        var top = await observations
            .GroupBy(x => x.StoreId)
            .Select(x => new { StoreId = x.Key, Observations = x.Count(), Contributors = x.Select(y => y.ContributorId).Distinct().Count() })
            .OrderByDescending(x => x.Observations).ThenBy(x => x.StoreId)
            .Take(TopCount)
            .ToListAsync();

        var ids = top.Select(x => x.StoreId).ToList();
        var stores = await _context.Store.AsNoTracking().Where(x => ids.Contains(x.Id)).ToDictionaryAsync(x => x.Id);

        return top.Select(x => new TopStoreModel
        {
            StoreId = x.StoreId,
            Name = stores[x.StoreId].Name,
            Chain = stores[x.StoreId].Chain,
            City = stores[x.StoreId].City,
            CountryCode = stores[x.StoreId].CountryCode,
            Observations = x.Observations,
            Contributors = x.Contributors,
        }).ToList();
    }

    private async Task<List<TopContributorModel>> TopContributors(DateTime? from, DateTime to)
    {
        var top = await _context.Capture.AsNoTracking()
            .Where(x => x.CreatedTimestamp < to)
            .WhereIf(from is not null, x => x.CreatedTimestamp >= from)
            .GroupBy(x => x.ContributorId)
            .Select(x => new
            {
                ContributorId = x.Key,
                Captures = x.Count(),
                Accepted = x.Count(y => y.Status == CaptureStatusConstants.Accepted),
                NeedsReview = x.Count(y => y.Status == CaptureStatusConstants.NeedsReview || y.Status == CaptureStatusConstants.AwaitingVerification),
                LastCaptureAt = x.Max(y => y.CreatedTimestamp),
            })
            .OrderByDescending(x => x.Captures).ThenBy(x => x.ContributorId)
            .Take(TopCount)
            .ToListAsync();

        var ids = top.Select(x => x.ContributorId).ToList();
        var blocked = await _context.Contributor.AsNoTracking().Where(x => ids.Contains(x.Id) && x.IsBlocked).Select(x => x.Id).ToListAsync();

        return top.Select(x => new TopContributorModel
        {
            ContributorId = x.ContributorId,
            IsBlocked = blocked.Contains(x.ContributorId),
            Captures = x.Captures,
            Accepted = x.Accepted,
            NeedsReview = x.NeedsReview,
            LastCaptureAt = x.LastCaptureAt.ToLocalDateTime(),
        }).ToList();
    }
}
