using Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Services;

public interface ISupportMessageService
{
    /// <summary>The caller's conversation with the administrator, oldest first (the latest <see cref="SupportMessageService.MaxItems"/>).</summary>
    [QueryMethod]
    Task<SupportMessageListModel> Get();

    [CommandMethod]
    Task<SupportMessageModel> Create(SupportMessageCreateModel model);

    /// <summary>Marks every reply as opened.</summary>
    [CommandMethod]
    Task MarkRead();
}

[ScopedLifetime]
public class SupportMessageService : ServiceBase, ISupportMessageService
{
    public const int MaxItems = 200;

    /// <summary>Messages one person may send in 24 hours.</summary>
    public const int DailyLimit = 10;

    public SupportMessageService(IServiceConfiguration serviceConfiguration)
        : base(serviceConfiguration)
    {
    }

    public async Task<SupportMessageListModel> Get()
    {
        var contributorId = await GetCallerContributorId();

        var latest = await _context.SupportMessage.AsNoTracking()
            .Where(x => x.ContributorId == contributorId)
            .OrderByDescending(x => x.CreatedTimestamp).ThenBy(x => x.Id)
            .Take(MaxItems)
            .ToListAsync();
        var unread = await _context.SupportMessage.AsNoTracking()
            .CountAsync(x => x.ContributorId == contributorId && x.Direction == MessageDirectionConstants.FromAdmin && x.ReadAt == null);

        latest.Reverse();
        return new SupportMessageListModel { Items = latest.Select(x => x.ToModel()).ToList(), UnreadCount = unread };
    }

    public async Task<SupportMessageModel> Create(SupportMessageCreateModel model)
    {
        model.Validate();
        var contributorId = await GetCallerContributorId();

        var since = CurrentDate.AddDays(-1);
        var sent = await _context.SupportMessage.AsNoTracking()
            .CountAsync(x => x.ContributorId == contributorId && x.Direction == MessageDirectionConstants.FromUser && x.CreatedTimestamp > since);
        if (sent >= DailyLimit)
        {
            throw new MessageLimitedException();
        }

        var item = new DbEntity.SupportMessage
        {
            ContributorId = contributorId,
            Direction = MessageDirectionConstants.FromUser,
            Body = model.Body.Trim(),
        };
        _context.SupportMessage.Add(item);
        await _context.SaveChangesAsync();
        return item.ToModel();
    }

    public async Task MarkRead()
    {
        var contributorId = await GetCallerContributorId();
        var unread = await _context.SupportMessage
            .Where(x => x.ContributorId == contributorId && x.Direction == MessageDirectionConstants.FromAdmin && x.ReadAt == null)
            .ToListAsync();
        if (unread.Count == 0)
        {
            return;
        }

        var now = CurrentDate;
        foreach (var item in unread)
        {
            item.ReadAt = now;
        }

        await _context.SaveChangesAsync();
    }
}
