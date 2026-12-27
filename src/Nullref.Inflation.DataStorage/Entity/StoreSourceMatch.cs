namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>
/// Another source record that stands for the same store: an Overture place merged into an OpenStreetMap store, a second record from the same source, or a source record matched to a store a person added. The store's own record is <see cref="Store.Source"/> and <see cref="Store.SourceId"/>, never a row here. <see cref="Source"/> with <see cref="SourceId"/> is unique, so a re-import finds the store again by id.
/// </summary>
public class StoreSourceMatch : AuditableEntityBase
{
    public readonly struct MaxLengthValues
    {
        public const int SourceId = Store.MaxLengthValues.SourceId;
    }

    [PrimaryKeyExtended(clustered: false)]
    public Guid Id { get; internal set; } = Guid.NewGuid();

    [Required]
    [Indexed]
    public Guid StoreId { get; set; }
    public virtual Store Store { get; set; }

    [Required]
    [EnumConstraint(typeof(StoreSourceConstants))]
    public StoreSourceConstants Source { get; set; } = StoreSourceConstants.Unknown;

    /// <summary>The record's id in <see cref="Source"/>, in the same form as <see cref="Store.SourceId"/>.</summary>
    [Required]
    [MaxLength(MaxLengthValues.SourceId)]
    public string SourceId { get; set; } = string.Empty;
}
