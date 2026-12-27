using Nullref.Inflation.AdminServices.Features.Statistics.Models;
using Nullref.Inflation.AdminServices.Features.Statistics.Services;

namespace Nullref.Inflation.AdminApi.Tests.Features;

public class StatisticsServiceTests : TestBase
{
    private static StatisticsService Sut(IServiceConfiguration configuration) => new(configuration);

    private StatisticsService Sut() => Sut(Configuration());

    private DateTime Now => Dates.CurrentDate;

    /// <summary>The context stamps the audit time on insert, so a row's age is set by a second save.</summary>
    private static async Task Save<T>(DataContext context, T entity, DateTime createdAt)
        where T : class
    {
        context.Add(entity);
        await context.SaveChangesAsync();
        context.Entry(entity).Property("CreatedTimestamp").CurrentValue = createdAt;
        await context.SaveChangesAsync();
    }

    private async Task<Guid> Contributor(int daysAgo, bool blocked = false)
    {
        var contributor = new DbEntity.Contributor(Guid.NewGuid()) { SecretHash = "hash", IsBlocked = blocked };
        await Save(NewContext(), contributor, Now.AddDays(-daysAgo));
        return contributor.Id;
    }

    private async Task<Guid> Store(string city, string? region, StoreSourceConstants source)
    {
        var store = new DbEntity.Store { Name = city, CountryCode = "EE", City = city, Region = region, Latitude = 59.4, Longitude = 24.7, Source = source, SourceId = source == StoreSourceConstants.User ? null : Guid.NewGuid().ToString() };
        await Save(NewContext(), store, Now.AddDays(-20));
        return store.Id;
    }

    private async Task<Guid> Product(string name)
    {
        var product = new DbEntity.Product { Gtin = Guid.NewGuid().ToString("N")[..14], NameRaw = name, Quantity = 500, Unit = UnitConstants.Gram };
        await Save(NewContext(), product, Now);
        return product.Id;
    }

    private async Task<Guid> Capture(Guid contributorId, Guid storeId, CaptureStatusConstants status, int daysAgo, Action<DbEntity.Capture>? with = null)
    {
        var capture = new DbEntity.Capture { ContributorId = contributorId, ClientCaptureId = Guid.NewGuid(), StoreId = storeId, ObservedAt = Now.AddDays(-daysAgo), Status = status };
        with?.Invoke(capture);
        await Save(NewContext(), capture, Now.AddDays(-daysAgo));
        return capture.Id;
    }

    private async Task Observation(Guid contributorId, Guid storeId, Guid productId, int daysAgo, string currency = "EUR")
    {
        var captureId = await Capture(contributorId, storeId, CaptureStatusConstants.Accepted, daysAgo);
        var observation = new DbEntity.PriceObservation
        {
            CaptureId = captureId,
            ProductId = productId,
            StoreId = storeId,
            ContributorId = contributorId,
            ObservedAt = Now.AddDays(-daysAgo),
            Price = 2,
            CurrencyCode = currency,
            PriceType = PriceTypeConstants.Regular,
            Quantity = 500,
            Unit = UnitConstants.Gram,
        };
        await Save(NewContext(), observation, Now.AddDays(-daysAgo));
    }

    [Fact]
    public async Task GetSummary_EmptyDatabase_ReturnsZerosAndNoOldest()
    {
        // Act
        var result = await Sut().GetSummary(new StatisticsQueryModel { Days = 7 });

        // Assert
        Assert.Equal(0, result.Registrations.Total);
        Assert.Equal(0, result.Captures.Total);
        Assert.Equal(0, result.Captures.Previous);
        Assert.Equal(0, result.ActiveContributors);
        Assert.Null(result.OldestAwaitingReview);
        Assert.Null(result.OldestPending);
    }

    [Fact]
    public async Task GetSummary_WithRange_ComparesAgainstThePreviousPeriod()
    {
        // Arrange: registrations today, yesterday, 6, 7, 13 and 40 days ago.
        var recent = await Contributor(0);
        await Contributor(1);
        await Contributor(6);
        await Contributor(7);
        await Contributor(13, blocked: true);
        await Contributor(40);
        var store = await Store("Tartu", null, StoreSourceConstants.User);
        await Store("Tallinn", "Harju", StoreSourceConstants.OpenStreetMap);
        await Capture(recent, store, CaptureStatusConstants.NeedsReview, 2);
        await Capture(recent, store, CaptureStatusConstants.Pending, 0);
        await Capture(recent, store, CaptureStatusConstants.Rejected, 8);

        // Act
        var result = await Sut().GetSummary(new StatisticsQueryModel { Days = 7 });

        // Assert
        Assert.Equal((6, 1, 1, 3, 2, 5, 1), (result.Registrations.Total, result.Registrations.Today, result.Registrations.Yesterday, result.Registrations.Last7Days, result.Registrations.Previous7Days, result.Registrations.Last30Days, result.Registrations.Previous30Days));
        Assert.Equal(1, result.Registrations.Blocked);
        Assert.Equal((3, 2, 1), (result.Captures.Total, result.Captures.Current, result.Captures.Previous));
        Assert.Equal(2, result.Stores.Total);
        Assert.Equal(1, result.UserStores.Total);
        Assert.Equal((1, 1), (result.ActiveContributors, result.PreviousActiveContributors));
        Assert.Equal((1, 1), (result.AwaitingReview, result.Pending));
        Assert.Equal(Now.AddDays(-2), result.OldestAwaitingReview!.Value.ToDateTimeUnspecified());
    }

    [Fact]
    public async Task GetSummary_WithoutDays_HasNoPrevious()
    {
        await Contributor(400);
        var store = await Store("Tartu", null, StoreSourceConstants.User);
        await Capture(await Contributor(1), store, CaptureStatusConstants.Pending, 300);

        var result = await Sut().GetSummary(new StatisticsQueryModel());

        Assert.Equal((1, 1), (result.Captures.Total, result.Captures.Current));
        Assert.Null(result.Captures.Previous);
        Assert.Null(result.PreviousActiveContributors);
    }

    [Theory]
    [InlineData(0)]
    [InlineData(-1)]
    [InlineData(StatisticsQueryModel.MaxDays + 1)]
    public async Task GetSummary_DaysOutOfRange_Throws(int days)
    {
        await Assert.ThrowsAsync<RequestValidationException>(() => Sut().GetSummary(new StatisticsQueryModel { Days = days }));
    }

    [Fact]
    public async Task GetActivity_WithRange_ReturnsEveryDayIncludingEmptyOnes()
    {
        // Arrange
        var contributor = await Contributor(2);
        var store = await Store("Tartu", null, StoreSourceConstants.User);
        var product = await Product("Butter");
        await Observation(contributor, store, product, 2);
        await Capture(contributor, store, CaptureStatusConstants.NeedsReview, 0);
        await Capture(contributor, store, CaptureStatusConstants.Pending, 9);

        // Act
        var result = await Sut().GetActivity(new StatisticsQueryModel { Days = 3 });

        // Assert
        Assert.Equal(3, result.Items.Count);
        Assert.Equal(LocalDate.FromDateTime(Now.AddDays(-2)), result.Items[0].Date);
        Assert.Equal((1, 1, 1), (result.Items[0].Registrations, result.Items[0].CapturesAccepted, result.Items[0].Observations));
        Assert.Equal((0, 0, 0), (result.Items[1].Registrations, result.Items[1].CapturesAccepted, result.Items[1].Observations));
        Assert.Equal((1, 1), (result.Items[2].CapturesNeedsReview, result.Items[2].Products));
        Assert.Equal(0, result.Items.Sum(x => x.CapturesPending));
    }

    [Fact]
    public async Task GetActivity_EverythingWithNoData_IsEmpty()
    {
        var result = await Sut().GetActivity(new StatisticsQueryModel());

        Assert.Empty(result.Items);
    }

    [Fact]
    public async Task GetActivity_EverythingWithAnAbsurdDeviceTime_StopsAtTheFloor()
    {
        var contributor = await Contributor(1);
        var store = await Store("Tartu", null, StoreSourceConstants.User);
        await Observation(contributor, store, await Product("Butter"), 40000);

        var result = await Sut().GetActivity(new StatisticsQueryModel());

        Assert.True(result.Items.Count <= StatisticsQueryModel.MaxDays);
    }

    [Fact]
    public async Task GetBreakdown_GroupsDataPointsAndRanksStoresAndContributors()
    {
        // Arrange
        var busy = await Contributor(5);
        var quiet = await Contributor(5, blocked: true);
        var tartu = await Store("Tartu", "Tartu maakond", StoreSourceConstants.OpenStreetMap);
        var narva = await Store("Narva", null, StoreSourceConstants.User);
        var product = await Product("Butter");
        await Observation(busy, tartu, product, 0);
        await Observation(busy, tartu, product, 1);
        await Observation(quiet, narva, product, 1, "USD");
        await Observation(quiet, narva, product, 30);

        // Act
        var result = await Sut().GetBreakdown(new StatisticsQueryModel { Days = 7 });

        // Assert
        var country = Assert.Single(result.ByCountry);
        Assert.Equal(("EE", 3, 2, 2), (country.CountryCode, country.Observations, country.Stores, country.Contributors));
        Assert.Equal(["EUR:2", "USD:1"], result.ByCurrency.Select(x => $"{x.Label}:{x.Count}"));
        Assert.Equal(["Tartu maakond:2", ":1"], result.ByRegion.Select(x => $"{x.Name}:{x.Observations}"));
        Assert.Equal(["Tartu", "Narva"], result.ByCity.Select(x => x.Name));
        Assert.Equal(["Tartu:2", "Narva:1"], result.TopStores.Select(x => $"{x.Name}:{x.Observations}"));
        Assert.Equal([(busy, 2, false), (quiet, 1, true)], result.TopContributors.Select(x => (x.ContributorId, x.Captures, x.IsBlocked)));
        Assert.Equal("Regular", Assert.Single(result.ByPriceType).Label);
    }

    [Fact]
    public async Task GetPipeline_CountsStatusesAgesReasonsAndReading()
    {
        // Arrange
        var contributor = await Contributor(50);
        var store = await Store("Tartu", null, StoreSourceConstants.User);
        await Capture(contributor, store, CaptureStatusConstants.NeedsReview, 0, x => x.ReviewReasons = ["Price divided by size is 5.75 per kilogram, but the label says 6.10."]);
        await Capture(contributor, store, CaptureStatusConstants.NeedsReview, 3, x =>
        {
            x.ReviewReasons = ["Price divided by size is 1.00 per kilogram, but the label says 2.00.", "A new product needs a name."];
            x.PhotoPath = "a.jpg";
            x.Attempts = 2;
        });
        await Capture(contributor, store, CaptureStatusConstants.NeedsReview, 10);
        await Capture(contributor, store, CaptureStatusConstants.NeedsReview, 45);
        await Capture(contributor, store, CaptureStatusConstants.Accepted, 1, x =>
        {
            x.Extraction = new DbEntity.CaptureExtraction { Price = 2 };
            x.PhotoPath = "b.jpg";
            x.ScannedBarcode = "123";
            x.ProductBarcode = "456";
        });

        // Act
        var result = await Sut().GetPipeline(new StatisticsQueryModel { Days = 7 });

        // Assert
        Assert.Equal((1, 2), (result.InRange.Accepted, result.InRange.NeedsReview));
        Assert.Equal((1, 4), (result.AllTime.Accepted, result.AllTime.NeedsReview));
        Assert.Equal((1, 1, 1, 1), (result.ReviewAge.UnderOneDay, result.ReviewAge.OneToSevenDays, result.ReviewAge.SevenToThirtyDays, result.ReviewAge.OverThirtyDays));
        Assert.Equal(
            ["Price divided by size is … per kilogram, but the label says ….:2", "A new product needs a name.:1"],
            result.ReviewReasons.Select(x => $"{x.Label}:{x.Count}"));
        Assert.Equal((1, 1, 1), (result.Reading.ReadByClaude, result.Reading.PhotoNotRead, result.Reading.WithoutPhoto));
        Assert.Equal((1, 1, 1, 1), (result.Reading.WithShelfCode, result.Reading.WithProductBarcode, result.Reading.WithBothBarcodes, result.Reading.Retried));
    }

    [Fact]
    public async Task GetCatalog_CountsSizeAndGaps()
    {
        // Arrange
        var contributor = await Contributor(1);
        var store = await Store("Tartu", null, StoreSourceConstants.User);
        await Store("Narva", "Ida-Viru", StoreSourceConstants.OpenStreetMap);
        var priced = await Product("Butter");
        await Product("Unpriced");
        await Observation(contributor, store, priced, 0);
        var context = NewContext();
        context.ShelfCode.Add(new DbEntity.ShelfCode { Code = "1", ScopeKey = "chain:EE:X", ProductId = priced, CountryCode = "EE", Chain = "X", ConfirmationCount = 3 });
        context.ShelfCode.Add(new DbEntity.ShelfCode { Code = "2", ScopeKey = $"store:{store}", ProductId = priced, CountryCode = "EE", StoreId = store, ConfirmationCount = 1 });
        await context.SaveChangesAsync();

        // Act
        var result = await Sut().GetCatalog();

        // Assert
        Assert.Equal((2, 1, 2, 2), (result.Products.Total, result.Products.WithoutPrice, result.Products.WithoutBrand, result.Products.WithoutEnglishName));
        Assert.Equal("Gram", Assert.Single(result.Products.ByUnit).Label);
        Assert.Equal((2, 1, 1, 4, 1), (result.ShelfCodes.Total, result.ShelfCodes.ChainScoped, result.ShelfCodes.StoreScoped, result.ShelfCodes.Confirmations, result.ShelfCodes.ConfirmedOnce));
        Assert.Equal((2, 2, 0, 1, 1), (result.Stores.Total, result.Stores.WithoutChain, result.Stores.WithoutCoordinates, result.Stores.WithoutRegion, result.Stores.WithoutPrice));
        Assert.Equal(["OpenStreetMap", "User"], result.Stores.BySource.Select(x => x.Label));
    }

    [Fact]
    public async Task GetAi_SumsTokensCostAndGroupsByModelAndDay()
    {
        // Arrange
        var photo = Guid.NewGuid();
        var context = NewContext();
        DbEntity.AiCall Call(string provider, string model, int daysAgo, AiCallOutcomeConstants outcome, decimal? cost, Guid? request = null) => new()
        {
            StartedAt = Now.AddDays(-daysAgo), DurationMs = 1000, Operation = AiCallOperationConstants.ReadLabel, Outcome = outcome, Provider = provider, Model = model,
            InputTokens = 100, OutputTokens = 10, CostUsd = cost, MaxTokens = 500, ImageBytes = 2000, ClientRequestId = request,
        };
        context.AiCall.AddRange(
            Call("OpenRouter", "m1", 0, AiCallOutcomeConstants.Succeeded, 0.0004m, photo),
            Call("OpenRouter", "m1", 0, AiCallOutcomeConstants.Unusable, 0.0002m, photo),
            Call("DeepSeek", "m2", 1, AiCallOutcomeConstants.Succeeded, null, Guid.NewGuid()),
            Call("DeepSeek", "m2", 40, AiCallOutcomeConstants.Succeeded, null));
        await context.SaveChangesAsync();

        // Act
        var result = await Sut().GetAi(new StatisticsQueryModel { Days = 7 });

        // Assert
        Assert.Equal((3, 1, 2), (result.Calls, result.Unsuccessful, result.Photos));
        Assert.Equal((300, 30), (result.InputTokens, result.OutputTokens));
        Assert.Equal((0.0006m, 2), (result.ReportedCostUsd, result.CallsWithCost));
        Assert.Equal(["m1:2", "m2:1"], result.ByModel.Select(x => $"{x.Model}:{x.Calls}"));
        Assert.Equal(2, result.Daily.Count);
        Assert.Equal(220, result.Daily[1].Tokens);
    }

    [Fact]
    public async Task GetAi_TopUploaders_RanksContributorsByUploadedBytes()
    {
        // Arrange
        var small = await Contributor(50);
        var big = await Contributor(50);
        var store = await Store("Tartu", null, StoreSourceConstants.User);
        await Capture(small, store, CaptureStatusConstants.Accepted, 1, x => { x.UploadedBytes = 1000; x.StoredBytes = 500; });
        await Capture(big, store, CaptureStatusConstants.Accepted, 1, x => { x.UploadedBytes = 3000; x.StoredBytes = 1000; });
        await Capture(big, store, CaptureStatusConstants.Accepted, 2, x => { x.UploadedBytes = 2000; x.StoredBytes = 800; });
        await Capture(big, store, CaptureStatusConstants.Accepted, 30, x => x.UploadedBytes = 9000);
        await Capture(small, store, CaptureStatusConstants.Accepted, 1);

        // Act
        var week = (await Sut().GetAi(new StatisticsQueryModel { Days = 7 })).TopUploaders;
        var all = (await Sut().GetAi(new StatisticsQueryModel())).TopUploaders;

        // Assert
        Assert.Equal([(big, 2, 5000L, 1800L), (small, 1, 1000L, 500L)], week.Select(x => (x.ContributorId, x.Images, x.UploadedBytes, x.StoredBytes)));
        Assert.Equal((3, 14000L), (all[0].Images, all[0].UploadedBytes));
    }

    [Fact]
    public async Task GetAi_NoCalls_ReturnsZeros()
    {
        var result = await Sut().GetAi(new StatisticsQueryModel { Days = 7 });

        Assert.Equal((0, 0m, 0d), (result.Calls, result.ReportedCostUsd, result.AverageDurationMs));
        Assert.Empty(result.ByModel);
    }

    [Fact]
    public async Task GetPipeline_ReportsCaptureMetadata()
    {
        // Arrange
        var contributor = await Contributor(50);
        var store = await Store("Tartu", null, StoreSourceConstants.User);
        await Capture(contributor, store, CaptureStatusConstants.Accepted, 1, x =>
        {
            x.PhotoPath = "a.jpg"; x.UploadMode = "wifi"; x.UploadedBytes = 200; x.StoredBytes = 100; x.AutoVerify = true; x.VerifiedAutomatically = true; x.BarcodesDiffered = true; x.DepositAmount = 0.1m;
        });
        await Capture(contributor, store, CaptureStatusConstants.Accepted, 1, x => { x.PhotoPath = "b.jpg"; x.UploadedBytes = 400; x.StoredBytes = 300; });

        // Act
        var result = (await Sut().GetPipeline(new StatisticsQueryModel { Days = 7 })).Metadata;

        // Assert
        Assert.Equal(["Not reported:1", "wifi:1"], result.ByUploadMode.Select(x => $"{x.Label}:{x.Count}"));
        Assert.Equal((300d, 200d), (result.AverageUploadedBytes, result.AverageStoredBytes));
        Assert.Equal((1, 1, 1, 1), (result.AutoVerify, result.VerifiedAutomatically, result.BarcodesDiffered, result.WithDeposit));
    }

    [Fact]
    public async Task GetCatalog_CountsMetadataAndCodeLookup()
    {
        // Arrange
        var context = NewContext();
        context.Product.Add(new DbEntity.Product { Gtin = "1", NameRaw = "A", NameEnIsMachine = true, NameLanguage = "et", Grade = "I", Quantity = 1, Unit = UnitConstants.Gram });
        context.Store.Add(new DbEntity.Store { Name = "S", CountryCode = "EE", City = "Tartu", Address = "x 1", ScanCount = 4 });
        context.CodeBridge.Add(new DbEntity.CodeBridge { ScopeKey = "k", Code = "9", Gtin = "123", Source = CodeBridgeSourceConstants.PackageScan, FetchedAt = Now });
        context.CodeBridge.Add(new DbEntity.CodeBridge { ScopeKey = "k", Code = "8", Source = CodeBridgeSourceConstants.WalmartPage, FetchedAt = Now });
        context.TagBarcodeEvidence.Add(new DbEntity.TagBarcodeEvidence { ScopeKey = "k", CountryCode = "EE", Matches = 5, Mismatches = 1, TrustedAt = Now, LastEvidenceAt = Now });
        await context.SaveChangesAsync();

        // Act
        var result = await Sut().GetCatalog();

        // Assert
        Assert.Equal((1, 1, "et"), (result.Products.WithGrade, result.Products.MachineTranslatedNames, result.Products.ByNameLanguage[0].Label));
        Assert.Equal((0, 1, 1, 4), (result.Stores.WithoutAddress, result.Stores.WithoutPostalCode, result.Stores.Scanned, result.Stores.Scans));
        Assert.Equal((2, 1, 1, 5, 1), (result.CodeLookup.Bridges, result.CodeLookup.BridgesWithGtin, result.CodeLookup.TrustedScopes, result.CodeLookup.EvidenceMatches, result.CodeLookup.EvidenceMismatches));
    }

    private async Task Session(Guid contributorId, Guid storeId, int daysAgo, int seconds, int scans)
    {
        var started = Now.AddDays(-daysAgo);
        var session = new DbEntity.ScanSession { ContributorId = contributorId, StoreId = storeId, StartedAt = started, EndedAt = started.AddSeconds(seconds) };
        await Save(NewContext(), session, started);
        for (var i = 0; i < scans; i++)
        {
            await Capture(contributorId, storeId, CaptureStatusConstants.Accepted, daysAgo, x => x.ScanSessionId = session.Id);
        }
    }

    [Fact]
    public async Task GetSessions_AveragesMediansAndBuckets()
    {
        // Arrange: sessions of 1, 2 and 7 scans in the range, one long ago, and one capture with no session.
        var first = await Contributor(1);
        var second = await Contributor(1);
        var tartu = await Store("Tartu", null, StoreSourceConstants.User);
        var narva = await Store("Narva", null, StoreSourceConstants.User);
        await Session(first, tartu, 0, 0, 1);
        await Session(first, tartu, 1, 120, 2);
        await Session(second, narva, 2, 1200, 7);
        await Session(second, narva, 40, 60, 3);
        await Capture(first, tartu, CaptureStatusConstants.Accepted, 0);

        // Act
        var result = await Sut().GetSessions(new StatisticsQueryModel { Days = 7 });

        // Assert
        Assert.Equal((3, 2, 10, 1, 1), (result.Total, result.Contributors, result.Scans, result.SingleScan, result.CapturesWithoutSession));
        Assert.Equal((3.3m, 2m), (result.AverageScans, result.MedianScans));
        Assert.Equal((660m, 660m), (result.AverageDurationSeconds, result.MedianDurationSeconds));
        Assert.Equal([1, 1, 1, 0, 0], result.ByScanCount.Select(x => x.Count));
        Assert.Equal([1, 1, 0, 1, 0], result.ByDuration.Select(x => x.Count));
        Assert.Equal(["Tartu:2:3", "Narva:1:7"], result.TopStores.Select(x => $"{x.Name}:{x.Sessions}:{x.Scans}"));
    }

    [Fact]
    public async Task GetRecentCaptures_NewestFirst_JoinsModelCallsAndSumsSizes()
    {
        // Arrange: an older capture, and a newer one with a photo and two model calls (one by capture id, one by the phone's id).
        var contributor = await Contributor(1);
        var store = await Store("Tartu", null, StoreSourceConstants.User);
        await Capture(contributor, store, CaptureStatusConstants.Accepted, 3);
        var clientId = Guid.NewGuid();
        var newest = await Capture(contributor, store, CaptureStatusConstants.NeedsReview, 0, c =>
        {
            c.ClientCaptureId = clientId;
            c.UploadedBytes = 3000;
            c.StoredBytes = 2000;
            c.UploadMode = "single";
            c.DetectedBarcodes = [new DbEntity.DetectedBarcode { Value = "123" }];
            c.Extraction = new DbEntity.CaptureExtraction { ShelfCodes = ["a", "b"], PrintedBarcodes = [new DbEntity.PrintedBarcode { Value = "1" }] };
        });
        var context = NewContext();
        DbEntity.AiCall Call(Guid? capture, Guid? request, decimal? cost) => new()
        {
            StartedAt = Now, DurationMs = 1500, Operation = AiCallOperationConstants.ReadLabel, Outcome = AiCallOutcomeConstants.Succeeded, Provider = "OpenRouter", Model = "m1",
            InputTokens = 100, OutputTokens = 10, CostUsd = cost, MaxTokens = 500, ImageBytes = 2000, ImageWidth = 800, ImageHeight = 600, CaptureId = capture, ClientRequestId = request,
        };
        context.AiCall.AddRange(Call(newest, null, 0.0004m), Call(null, clientId, 0.0001m));
        await context.SaveChangesAsync();

        // Act
        var result = await Sut().GetRecentCaptures();

        // Assert
        Assert.Equal(2, result.Count);
        Assert.Equal(newest, result.Items[0].CaptureId);
        var top = result.Items[0];
        Assert.Equal((1, 2, 1), (top.DetectedBarcodes, top.ShelfCodes, top.PrintedBarcodes));
        Assert.Equal((2, 0.0005m, 3000, 800, 600), (top.AiCalls, top.ReportedCostUsd, top.UploadedBytes, top.ImageWidth, top.ImageHeight));
        Assert.Equal((1, 3000L, 2000L, 2, 0.0005m, 2), (result.Photos, result.UploadedBytes, result.StoredBytes, result.AiCalls, result.ReportedCostUsd, result.CallsWithCost));
        Assert.False(result.Items[1].HasPhoto);
        Assert.Equal(0, result.Items[1].AiCalls);
    }

    [Fact]
    public async Task GetRecentCaptures_EmptyDatabase_IsEmpty()
    {
        var result = await Sut().GetRecentCaptures();

        Assert.Equal(0, result.Count);
        Assert.Empty(result.Items);
    }

    [Fact]
    public async Task GetSessions_EmptyDatabase_HasNoAverages()
    {
        var result = await Sut().GetSessions(new StatisticsQueryModel());

        Assert.Equal(0, result.Total);
        Assert.Null(result.AverageScans);
        Assert.Null(result.MedianDurationSeconds);
        Assert.All(result.ByDuration, x => Assert.Equal(0, x.Count));
    }

    [Fact]
    public async Task GetProducts_OrdersByDataPoints()
    {
        var contributor = await Contributor(1);
        var store = await Store("Tartu", null, StoreSourceConstants.User);
        await Product("Apple juice");
        var butter = await Product("Butter");
        await Observation(contributor, store, butter, 0);

        var result = await Sut().GetProducts(new ProductSearchQueryModel());

        Assert.Equal(["Butter:1", "Apple juice:0"], result.Items.Select(x => $"{x.Name}:{x.Observations}"));
    }
}
