using Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Models;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Utilities;

public static class Extensions
{
    public static SupportMessageModel ToModel(this DbEntity.SupportMessage item) => new()
    {
        MessageId = item.Id,
        FromAdmin = item.Direction == MessageDirectionConstants.FromAdmin,
        Body = item.Body,
        SentAt = item.CreatedTimestamp.ToLocalDateTime(),
        IsRead = item.ReadAt is not null,
    };
}
