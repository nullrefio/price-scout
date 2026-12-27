using Nullref.Inflation.AdminServices.Features.Messages.Models;
using Nullref.Inflation.AdminServices.Features.Messages.Utilities;

namespace Nullref.Inflation.AdminServices.Features.Messages.Services;

public interface IInboxService
{
    /// <summary>Conversations with unread messages first, then the newest. The latest <see cref="InboxService.MaxConversations"/>.</summary>
    [QueryMethod]
    Task<ListItemsModel<ConversationModel>> GetConversations();

    /// <summary>One person's messages, oldest first.</summary>
    [QueryMethod]
    Task<ListItemsModel<AdminMessageModel>> GetConversation(Guid contributorId);

    [CommandMethod]
    Task<AdminMessageModel> CreateReply(Guid contributorId, ReplyModel model);

    /// <summary>Marks the person's messages as opened.</summary>
    [CommandMethod]
    Task UpdateRead(Guid contributorId);
}

/// <summary>Reads and answers the messages people send from the app. It writes to <c>support_message</c> only; the admin database login needs insert and update on that table.</summary>
[ScopedLifetime]
public class InboxService : ServiceBase, IInboxService
{
    public const int MaxConversations = 200;
    public const int MaxMessages = 500;
    public const int PreviewLength = 140;

    public InboxService(IServiceConfiguration serviceConfiguration)
        : base(serviceConfiguration)
    {
    }

    public async Task<ListItemsModel<ConversationModel>> GetConversations()
    {
        var messages = _context.SupportMessage.AsNoTracking();
        var groups = await messages
            .GroupBy(x => x.ContributorId)
            .Select(x => new
            {
                ContributorId = x.Key,
                Count = x.Count(),
                Unread = x.Count(y => y.Direction == MessageDirectionConstants.FromUser && y.ReadAt == null),
                Last = x.Max(y => y.CreatedTimestamp),
            })
            .OrderByDescending(x => x.Unread > 0).ThenByDescending(x => x.Last).ThenBy(x => x.ContributorId)
            .Take(MaxConversations)
            .ToListAsync();

        var ids = groups.Select(x => x.ContributorId).ToList();
        var newest = await messages
            .Where(x => ids.Contains(x.ContributorId) && x.CreatedTimestamp == messages.Where(y => y.ContributorId == x.ContributorId).Max(y => y.CreatedTimestamp))
            .Select(x => new { x.ContributorId, x.Direction, x.Body, x.Id })
            .ToListAsync();
        var byContributor = newest.GroupBy(x => x.ContributorId).ToDictionary(x => x.Key, x => x.OrderBy(y => y.Id).Last());

        return new ListItemsModel<ConversationModel>
        {
            Items = groups.Select(x =>
            {
                var last = byContributor[x.ContributorId];
                return new ConversationModel
                {
                    ContributorId = x.ContributorId,
                    MessageCount = x.Count,
                    UnreadCount = x.Unread,
                    AwaitingReply = last.Direction == MessageDirectionConstants.FromUser,
                    LastBody = last.Body.Length <= PreviewLength ? last.Body : last.Body[..PreviewLength] + "…",
                    LastAt = x.Last.ToLocalDateTime(),
                };
            }).ToList(),
        };
    }

    public async Task<ListItemsModel<AdminMessageModel>> GetConversation(Guid contributorId)
    {
        var latest = await _context.SupportMessage.AsNoTracking()
            .Where(x => x.ContributorId == contributorId)
            .OrderByDescending(x => x.CreatedTimestamp).ThenBy(x => x.Id)
            .Take(MaxMessages)
            .ToListAsync();
        if (latest.Count == 0)
        {
            throw new EntityNotFoundException(nameof(_context.SupportMessage));
        }

        latest.Reverse();
        return new ListItemsModel<AdminMessageModel> { Items = latest.Select(x => x.ToAdminModel()).ToList() };
    }

    public async Task<AdminMessageModel> CreateReply(Guid contributorId, ReplyModel model)
    {
        model.Validate();
        if (!await _context.Contributor.AsNoTracking().AnyAsync(x => x.Id == contributorId))
        {
            throw new EntityNotFoundException(nameof(_context.Contributor));
        }

        var item = new DbEntity.SupportMessage
        {
            ContributorId = contributorId,
            Direction = MessageDirectionConstants.FromAdmin,
            Body = model.Body.Trim(),
        };
        _context.SupportMessage.Add(item);
        await _context.SaveChangesAsync();
        return item.ToAdminModel();
    }

    public async Task UpdateRead(Guid contributorId)
    {
        var unread = await _context.SupportMessage
            .Where(x => x.ContributorId == contributorId && x.Direction == MessageDirectionConstants.FromUser && x.ReadAt == null)
            .ToListAsync();
        var now = CurrentDate;
        foreach (var item in unread)
        {
            item.ReadAt = now;
        }

        if (unread.Count > 0)
        {
            await _context.SaveChangesAsync();
        }
    }
}
