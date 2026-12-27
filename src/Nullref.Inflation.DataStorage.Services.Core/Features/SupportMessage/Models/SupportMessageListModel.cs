namespace Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Models;

/// <summary>The caller's conversation, oldest first, with the number of replies not yet opened.</summary>
[ReadOnly(true)]
public class SupportMessageListModel : AbstractValidatableModel, IModel
{
    [Required]
    public IReadOnlyList<SupportMessageModel> Items { get; internal set; } = [];

    /// <summary>Replies from the administrator that the person has not opened.</summary>
    [Required]
    public int UnreadCount { get; internal set; }
}
