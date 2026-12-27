using System.Text.Json;

namespace Nullref.Inflation.MockData;

/// <summary>A real store, frozen from the imported store data so that a later import cannot change the mock data.</summary>
public record MockStore(string State, string City, string Name, string Chain, double Latitude, double Longitude, StoreSourceConstants Source, string SourceId);

public static class MockStores
{
    public const int PerState = 6;

    public static readonly JsonSerializerOptions Json = new() { PropertyNamingPolicy = JsonNamingPolicy.CamelCase, WriteIndented = true };

    public static IReadOnlyList<MockStore> Load()
    {
        using var stream = typeof(MockStores).Assembly.GetManifestResourceStream("stores.json")
            ?? throw new InvalidOperationException("The frozen store list is missing from the assembly.");
        return JsonSerializer.Deserialize<List<MockStore>>(stream, Json)!;
    }
}
