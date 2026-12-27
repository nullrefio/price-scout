namespace Nullref.Inflation.AdminServices.Features.Messages.Models;

[ReadOnly(true)]
public class AdminMessageModel : AbstractValidatableModel, IModel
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

    /// <summary>For the person's message: whether the administrator has opened it. For a reply: whether the app has shown it.</summary>
    [Required]
    public bool IsRead { get; internal set; }
}
