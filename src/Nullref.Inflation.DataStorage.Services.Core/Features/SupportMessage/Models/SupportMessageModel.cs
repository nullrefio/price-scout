namespace Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Models;

/// <summary>One message in the caller's conversation with the administrator.</summary>
[ReadOnly(true)]
public class SupportMessageModel : AbstractValidatableModel, IModel
{
    [Required]
    public Guid MessageId { get; internal set; }

    /// <summary>True when the administrator wrote it.</summary>
    [Required]
    public bool FromAdmin { get; internal set; }

    [Required]
    public string Body { get; internal set; } = string.Empty;

    /// <summary>UTC.</summary>
    [Required, LocalDateTimeRange]
    public LocalDateTime SentAt { get; internal set; }

    /// <summary>For a reply: false until the app has fetched it and the person has opened the conversation.</summary>
    [Required]
    public bool IsRead { get; internal set; }
}
