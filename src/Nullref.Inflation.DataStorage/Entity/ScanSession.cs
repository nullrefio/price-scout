using Nullref.Common.ModelBases;

namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>
/// One visit of a contributor to a store: consecutive captures there. Its bounds are the first and last <see cref="Capture.ObservedAt"/>, and its size is the number of captures.
/// </summary>
public class ScanSession : AuditableEntityBase
{
    [PrimaryKeyExtended(clustered: false)]
    public Guid Id { get; internal set; } = Guid.NewGuid();

    [Required]
    public Guid ContributorId { get; set; }
    public virtual Contributor Contributor { get; set; }

    [Required]
    [Indexed]
    public Guid StoreId { get; set; }
    public virtual Store Store { get; set; }

    /// <summary>UTC.</summary>
    [Required]
    public DateTime StartedAt { get; set; } = DateTime.UtcNow;

    /// <summary>UTC. Equal to <see cref="StartedAt"/> while there is one capture.</summary>
    [Required]
    public DateTime EndedAt { get; set; } = DateTime.UtcNow;

    public virtual ICollection<Capture> CaptureList { get; set; } = [];
}
