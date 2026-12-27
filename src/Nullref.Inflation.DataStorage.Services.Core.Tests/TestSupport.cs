using System.Text.Json;
using Microsoft.EntityFrameworkCore.Diagnostics;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Photo.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests;

public sealed class FakeDateService : IDateService
{
    public Func<DateTime> Function => () => CurrentDate;
    public DateTime Today => CurrentDate.Date;
    public DateTime CurrentDate { get; set; } = new(2026, 12, 14, 12, 0, 0, DateTimeKind.Utc);
}

public sealed class FakeLabelExtractor : ILabelExtractor
{
    public Func<byte[], LabelExtractionResult> Result { get; set; } = _ => new LabelExtractionResult(LabelExtractionStatus.NotConfigured);
    public int Calls { get; private set; }

    public Task<LabelExtractionResult> Extract(byte[] jpeg, CancellationToken cancellationToken = default)
    {
        Calls++;
        return Task.FromResult(Result(jpeg));
    }

    public List<TagBox> Boxes { get; set; } = [];

    public Task<IReadOnlyList<TagBox>> LocateTags(byte[] jpeg, int maxTags, CancellationToken cancellationToken = default)
        => Task.FromResult<IReadOnlyList<TagBox>>([.. Boxes.Take(maxTags)]);

    public List<ShelfTag> Shelf { get; set; } = [];
    public int ShelfCalls { get; private set; }

    public ShelfExtractionResult? ShelfAnswerOverride { get; set; }

    public Task<ShelfExtractionResult> ExtractShelf(byte[] jpeg, int maxTags, CancellationToken cancellationToken = default)
    {
        ShelfCalls++;
        return Task.FromResult(ShelfAnswerOverride ?? new ShelfExtractionResult(LabelExtractionStatus.Succeeded, Shelf));
    }

    public void Read(DbEntity.CaptureExtraction extraction) => Result = _ => new LabelExtractionResult(LabelExtractionStatus.Succeeded, extraction);
}

public sealed class MemoryPhotoStorage : IPhotoStorage
{
    public Dictionary<string, byte[]> Files { get; } = [];

    /// <summary>When a file was written; a file with no entry counts as just now.</summary>
    public Dictionary<string, DateTime> Written { get; } = [];

    public Task<string> Save(Guid captureId, DateTime receivedAt, byte[] data)
    {
        var path = $"{captureId:N}.jpg";
        Files[path] = data;
        return Task.FromResult(path);
    }

    public Task<byte[]?> Read(string path) => Task.FromResult(Files.GetValueOrDefault(path));

    public bool Exists(string path) => Files.ContainsKey(path);

    public void Delete(string path) => Files.Remove(path);

    public List<string> DeleteOlderThan(DateTime cutoff, IReadOnlySet<string>? keep = null)
    {
        var old = Files.Keys.Where(x => Written.TryGetValue(x, out var at) && at < cutoff && keep?.Contains(x) != true).ToList();
        old.ForEach(x => Files.Remove(x));
        return old;
    }
}

/// <summary>What a person checked by hand for each photo in <c>samples/</c>, as an extractor would return it.</summary>
public static class Samples
{
    public static string Folder
    {
        get
        {
            var directory = new DirectoryInfo(AppContext.BaseDirectory);
            while (directory is not null && !File.Exists(Path.Combine(directory.FullName, "samples", "expected.json")))
            {
                directory = directory.Parent;
            }

            return directory is null ? throw new DirectoryNotFoundException("The samples folder was not found.") : Path.Combine(directory.FullName, "samples");
        }
    }

    public static List<(string File, DbEntity.CaptureExtraction Extraction)> All()
    {
        using var document = JsonDocument.Parse(File.ReadAllText(Path.Combine(Folder, "expected.json")));
        return document.RootElement.EnumerateArray()
            .Select(x => (x.GetProperty("file").GetString()!, new DbEntity.CaptureExtraction
            {
                Gtin = x.GetProperty("gtin").GetString(),
                NameRaw = x.GetProperty("name_raw").GetString(),
                NameEn = x.GetProperty("name_en").GetString(),
                Brand = x.GetProperty("brand").GetString(),
                Grade = x.TryGetProperty("grade", out var grade) ? grade.GetString() : null,
                Quantity = x.GetProperty("quantity").GetDecimal(),
                Unit = Unit(x.GetProperty("unit").GetString()),
                Price = x.GetProperty("price").GetDecimal(),
                CurrencyCode = x.GetProperty("currency").GetString(),
                UnitPriceLabel = x.GetProperty("unit_price_label").GetDecimal(),
                UnitPriceBasis = Unit(x.GetProperty("unit_price_basis").GetString()),
            }))
            .ToList();
    }

    private static UnitConstants Unit(string? value) => value switch
    {
        "g" => UnitConstants.Gram,
        "kg" => UnitConstants.Kilogram,
        "piece" => UnitConstants.Piece,
        _ => throw new InvalidOperationException($"Unknown unit {value}."),
    };
}

/// <summary>The smallest data the sanitizer and the upload checks accept as a JPEG.</summary>
public static class TestPhoto
{
    public static byte[] Jpeg() => [0xFF, 0xD8, 0xFF, 0xC0, 0x00, 0x04, 0x01, 0x02, 0xFF, 0xDA, 0x00, 0x04, 0x01, 0x02, 0x11, 0x22, 0xFF, 0xD9];
}

public abstract class TestBase : IDisposable
{
    private readonly DbContextOptions<DataContext> _options = new DbContextOptionsBuilder<DataContext>()
        .UseInMemoryDatabase(Guid.NewGuid().ToString())
        .ConfigureWarnings(x => x.Ignore(InMemoryEventId.TransactionIgnoredWarning))
        .Options;

    private readonly List<DataContext> _contexts = [];

    protected FakeDateService Dates { get; } = new();

    protected UserContextModel User { get; } = new();

    protected DataContext NewContext()
    {
        var context = new DataContext(new ContextStartup("test-user"), _options);
        _contexts.Add(context);
        return context;
    }

    /// <summary>A service configuration over its own context, as a new request scope would have.</summary>
    protected IServiceConfiguration Configuration() => new ServiceConfiguration(NewContext(), NullLoggerFactory.Instance, User, Dates);

    protected async Task<Guid> AddContributor(bool blocked = false)
    {
        var context = NewContext();
        var contributor = new DbEntity.Contributor(Guid.NewGuid()) { SecretHash = "hash", IsBlocked = blocked };
        context.Contributor.Add(contributor);
        await context.SaveChangesAsync();
        return contributor.Id;
    }

    protected async Task<Guid> AddStore(string countryCode = "EE", string city = "Tallinn", double latitude = 59.437, double longitude = 24.7536, string name = "TEST store", string? chain = null, string? state = null)
    {
        var context = NewContext();
        var store = new DbEntity.Store { Name = name, Chain = chain, CountryCode = countryCode, City = city, State = state, Latitude = latitude, Longitude = longitude };
        context.Store.Add(store);
        await context.SaveChangesAsync();
        return store.Id;
    }

    public void Dispose()
    {
        _contexts.ForEach(x => x.Dispose());
        GC.SuppressFinalize(this);
    }
}
