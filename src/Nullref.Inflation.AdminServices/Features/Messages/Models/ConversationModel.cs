namespace Nullref.Inflation.AdminServices.Features.Messages.Models;

/// <summary>One person's conversation with the administrator, as a row of the inbox.</summary>
[ReadOnly(true)]
public class ConversationModel : AbstractValidatableModel, IModel
{
    /// <summary>A pseudonymous device id. There is no name or email.</summary>
    [Required]
    public Guid ContributorId { get; internal set; }

    [Required]
    public int MessageCount { get; internal set; }

    /// <summary>Messages from the person that the administrator has not opened.</summary>
    [Required]
    public int UnreadCount { get; internal set; }

    /// <summary>True when the newest message is the person's, so a reply is owed.</summary>
    [Required]
    public bool AwaitingReply { get; internal set; }

    [Required]
    public string LastBody { get; internal set; } = string.Empty;

    /// <summary>UTC.</summary>
    [Required, LocalDateTimeRange]
    public LocalDateTime LastAt { get; internal set; }
}
