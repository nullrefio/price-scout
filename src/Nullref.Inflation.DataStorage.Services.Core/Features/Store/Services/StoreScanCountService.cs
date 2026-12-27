namespace Nullref.Inflation.DataStorage.Services.Core.Features.Store.Services;

public interface IStoreScanCountService
{
    /// <summary>Writes each store's number of scans to <c>ScanCount</c> and returns how many stores changed.</summary>
    Task<int> Refresh(CancellationToken cancellationToken = default);
}

[ScopedLifetime]
public class StoreScanCountService : ServiceBase, IStoreScanCountService
{
    public StoreScanCountService(IServiceConfiguration serviceConfiguration)
        : base(serviceConfiguration)
    {
    }

    public async Task<int> Refresh(CancellationToken cancellationToken = default)
    {
        var counts = await _context.Capture
            .Where(x => x.Status != CaptureStatusConstants.Rejected)
            .GroupBy(x => x.StoreId)
            .Select(x => new { StoreId = x.Key, Count = x.Count() })
            .ToDictionaryAsync(x => x.StoreId, x => x.Count, cancellationToken);
        var scanned = counts.Keys.ToList();

        // Also the stores that had a count, so one whose scans are gone drops to zero.
        var stores = await _context.Store
            .Where(x => x.ScanCount > 0 || scanned.Contains(x.Id))
            .ToListAsync(cancellationToken);
        var changed = 0;
        foreach (var store in stores)
        {
            var count = counts.GetValueOrDefault(store.Id);
            if (store.ScanCount != count)
            {
                store.ScanCount = count;
                changed++;
            }
        }

        await _context.SaveChangesAsync(cancellationToken);
        return changed;
    }
}
