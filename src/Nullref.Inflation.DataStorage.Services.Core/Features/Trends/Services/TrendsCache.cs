using System.Collections.Concurrent;
using Nullref.Inflation.DataStorage.Services.Core.Features.Trends.Models;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Trends.Services;

public interface ITrendsCache
{
    Task<TrendsOverviewModel> GetOrAdd(string key, Func<Task<TrendsOverviewModel>> make);
}

/// <summary>The figures move slowly and cost a pass over two years of prices, so they are kept for a while.</summary>
[SingletonLifetime]
public class TrendsCache : ITrendsCache
{
    private static readonly TimeSpan Lifetime = TimeSpan.FromMinutes(10);

    private readonly ConcurrentDictionary<string, (DateTime Made, Lazy<Task<TrendsOverviewModel>> Value)> _entries = new();

    public async Task<TrendsOverviewModel> GetOrAdd(string key, Func<Task<TrendsOverviewModel>> make)
    {
        var entry = _entries.AddOrUpdate(
            key,
            _ => (DateTime.UtcNow, new Lazy<Task<TrendsOverviewModel>>(make)),
            (_, old) => DateTime.UtcNow - old.Made < Lifetime ? old : (DateTime.UtcNow, new Lazy<Task<TrendsOverviewModel>>(make)));
        try
        {
            return await entry.Value.Value;
        }
        catch
        {
            _entries.TryRemove(key, out _);
            throw;
        }
    }
}
