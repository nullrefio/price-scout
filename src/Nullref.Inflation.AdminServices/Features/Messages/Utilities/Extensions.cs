using Nullref.Inflation.AdminServices.Features.Messages.Models;

namespace Nullref.Inflation.AdminServices.Features.Messages.Utilities;

public static class Extensions
{
    public static AdminMessageModel ToAdminModel(this DbEntity.SupportMessage item) => new()
    {
        MessageId = item.Id,
        FromAdmin = item.Direction == MessageDirectionConstants.FromAdmin,
        Body = item.Body,
        SentAt = item.CreatedTimestamp.ToLocalDateTime(),
        IsRead = item.ReadAt is not null,
    };
}
