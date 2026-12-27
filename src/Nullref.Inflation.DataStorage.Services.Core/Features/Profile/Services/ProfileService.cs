using Nullref.Inflation.DataStorage.Services.Core.Features.Photo.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Services;

public interface IProfileService
{
    [QueryMethod]
    Task<ProfileModel> Get();

    /// <summary>How prices have changed for the products the caller has sent.</summary>
    [QueryMethod]
    Task<PriceChangeListModel> GetPriceChange();

    /// <summary>Says whether the caller may take a new ID (a new account). Throws <see cref="IdChangeLimitedException"/> when the account is under a day old.</summary>
    [QueryMethod]
    Task CheckIdChange();

    /// <summary>Removes the caller and everything recorded under their id.</summary>
    [CommandMethod]
    Task Delete();
}

[ScopedLifetime]
public class ProfileService : ServiceBase, IProfileService
{
    private readonly IPhotoStorage _photos;

    public ProfileService(IServiceConfiguration serviceConfiguration, IPhotoStorage photos)
        : base(serviceConfiguration)
    {
        _photos = photos.ThrowIfArgumentNull();
    }

    public async Task<ProfileModel> Get()
    {
        var contributorId = await GetCallerContributorId();

        var contributor = await _context.Contributor.AsNoTracking()
            .FirstOrDefaultAsync(x => x.Id == contributorId)
            .ThrowIfNotFoundAsync(nameof(_context.Contributor));

        var captures = _context.Capture.AsNoTracking().Where(x => x.ContributorId == contributorId);
        var statusCounts = await captures
            .GroupBy(x => x.Status)
            .Select(x => new { Status = x.Key, Count = x.Count() })
            .ToDictionaryAsync(x => x.Status, x => x.Count);
        var productCount = await _context.PriceObservation.AsNoTracking()
            .Where(x => x.ContributorId == contributorId)
            .Select(x => x.ProductId)
            .Distinct()
            .CountAsync();
        var storeCount = await captures.Select(x => x.StoreId).Distinct().CountAsync();

        var sessions = await _context.ScanSession.AsNoTracking()
            .Where(x => x.ContributorId == contributorId)
            .Select(x => new { x.StartedAt, x.EndedAt })
            .ToListAsync();
        var sessionScanCount = await captures.CountAsync(x => x.ScanSessionId != null);
        var scanning = TimeSpan.FromTicks(sessions.Sum(x => (x.EndedAt - x.StartedAt).Ticks));

        var times = await captures.Select(x => new { x.ObservedAt, x.UtcOffsetMinutes }).ToListAsync();
        var offset = times.Count == 0 ? 0 : times.MaxBy(x => x.ObservedAt)!.UtcOffsetMinutes;
        var weeks = ScanWeeks.Count(times.Select(x => x.ObservedAt.AddMinutes(x.UtcOffsetMinutes)), CurrentDate.AddMinutes(offset));

        return contributor.ToModel(statusCounts, productCount, storeCount, sessions.Count, sessionScanCount, (int)Math.Round(scanning.TotalMinutes), weeks);
    }

    public async Task<PriceChangeListModel> GetPriceChange()
    {
        var contributorId = await GetCallerContributorId();
        var mine = await _context.PriceObservation.AsNoTracking()
            .Where(x => x.ContributorId == contributorId)
            .Select(x => new { x.ProductId, x.Store.CountryCode, x.CurrencyCode })
            .Distinct()
            .ToListAsync();
        var productIds = mine.Select(x => x.ProductId).Distinct().ToList();

        var recorded = await _context.PriceObservation.AsNoTracking()
            .Where(x => productIds.Contains(x.ProductId) && x.PriceType == PriceTypeConstants.Regular)
            .Select(x => new { x.ProductId, x.Product.NameRaw, x.ContributorId, x.StoreId, x.ObservedAt, x.Price, x.CurrencyCode, x.Quantity, x.Unit, x.Store.CountryCode })
            .ToListAsync();

        var items = recorded
            .GroupBy(x => new { x.ProductId, x.NameRaw })
            .SelectMany(product => PriceStatistics
                .Monthly(product.Select(x => new PricePoint(x.ContributorId, x.StoreId, x.ObservedAt, x.Price, x.CurrencyCode, x.Quantity, x.Unit, x.CountryCode)))
                .GroupBy(x => new { x.CountryCode, x.CurrencyCode, x.Unit })
                // Only places the caller has shopped, and only where there is something to compare.
                .Where(x => x.Count() > 1 && mine.Any(y => y.ProductId == product.Key.ProductId && y.CountryCode == x.Key.CountryCode && y.CurrencyCode == x.Key.CurrencyCode))
                .Select(x => x.ToPriceChange(product.Key.ProductId, product.Key.NameRaw)))
            .OrderByDescending(x => x.ChangePercent)
            .ToList();

        return new PriceChangeListModel
        {
            Items = items,
            MedianChangePercent = items.Count == 0 ? null : Math.Round(PriceStatistics.Median(items.Select(x => x.ChangePercent)), 1, MidpointRounding.AwayFromZero),
        };
    }

    public async Task CheckIdChange()
    {
        var contributorId = await GetCallerContributorId();
        var contributor = await _context.Contributor.AsNoTracking()
            .FirstOrDefaultAsync(x => x.Id == contributorId)
            .ThrowIfNotFoundAsync(nameof(_context.Contributor));
        var registered = contributor.CreatedTimestamp;

        if (CurrentDate - registered < IdChangeLimitedException.MinimumAge)
        {
            throw new IdChangeLimitedException();
        }
    }

    public async Task Delete()
    {
        var contributorId = await GetCallerContributorId();
        var contributor = await _context.Contributor
            .FirstOrDefaultAsync(x => x.Id == contributorId)
            .ThrowIfNotFoundAsync(nameof(_context.Contributor));
        var captures = await _context.Capture.Where(x => x.ContributorId == contributorId).ToListAsync();

        // Stores, products and shelf codes carry nothing about who added them, and other people's prices depend on them.
        _context.PriceObservation.RemoveRange(await _context.PriceObservation.Where(x => x.ContributorId == contributorId).ToListAsync());
        _context.Capture.RemoveRange(captures);
        _context.ScanSession.RemoveRange(await _context.ScanSession.Where(x => x.ContributorId == contributorId).ToListAsync());
        _context.SupportMessage.RemoveRange(await _context.SupportMessage.Where(x => x.ContributorId == contributorId).ToListAsync());
        // The counts stay, as prices others rely on do; who gave them does not.
        foreach (var evidence in await _context.TagBarcodeEvidence.ToListAsync())
        {
            if (evidence.ContributorIds.Contains(contributorId))
            {
                evidence.ContributorIds = [.. evidence.ContributorIds.Where(x => x != contributorId)];
            }
        }

        _context.Contributor.Remove(contributor);
        await _context.SaveChangesAsync();

        foreach (var path in captures.Select(x => x.PhotoPath).OfType<string>())
        {
            _photos.Delete(path);
        }
    }
}
