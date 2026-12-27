using Nullref.Common.ModelBases;

namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>
/// One message between a contributor and the administrator. A contributor has one conversation: every row with their id, oldest first. Gone with the contributor when they delete their data.
/// </summary>
public class SupportMessage : AuditableEntityBase
{
    public readonly struct MaxLengthValues
    {
        public const int Body = 2000;
    }

    [PrimaryKeyExtended(clustered: false)]
    public Guid Id { get; internal set; } = Guid.NewGuid();

    [Required]
    public Guid ContributorId { get; set; }
    public virtual Contributor Contributor { get; set; } = null!;

    [Required]
    public MessageDirectionConstants Direction { get; set; }

    [Required]
    [MaxLength(MaxLengthValues.Body)]
    public string Body { get; set; } = string.Empty;

    /// <summary>UTC. When the other side saw it: the administrator opening a user's message, or the app fetching the administrator's reply. Null while unread.</summary>
    public DateTime? ReadAt { get; set; }
}
