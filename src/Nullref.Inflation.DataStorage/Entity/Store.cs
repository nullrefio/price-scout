namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>The location of record for a price.</summary>
public class Store : AuditableEntityBase
{
    public readonly struct MaxLengthValues
    {
        public const int Name = 200;
        public const int Chain = 100;
        public const int CountryCode = 2;
        public const int State = 100;
        public const int Region = 100;
        public const int City = 100;
        public const int SourceId = 100;
        public const int Address = 200;
        public const int PostalCode = 20;
    }

    [PrimaryKeyExtended(clustered: false)]
    public Guid Id { get; internal set; } = Guid.NewGuid();

    [Required]
    [MaxLength(MaxLengthValues.Name)]
    public string Name { get; set; } = string.Empty;

    [MaxLength(MaxLengthValues.Chain)]
    public string? Chain { get; set; }

    [Required]
    [Indexed(name: "Location", columnIndex: 0)]
    public double Latitude { get; set; }

    [Required]
    [Indexed(name: "Location", columnIndex: 1)]
    public double Longitude { get; set; }

    /// <summary>ISO 3166-1 alpha-2.</summary>
    [Required]
    [MaxLength(MaxLengthValues.CountryCode)]
    public string CountryCode { get; set; } = string.Empty;

    [MaxLength(MaxLengthValues.State)]
    public string? State { get; set; }

    [MaxLength(MaxLengthValues.Region)]
    public string? Region { get; set; }

    [Required]
    [MaxLength(MaxLengthValues.City)]
    public string City { get; set; } = string.Empty;

    /// <summary>Street and house number as the sources give them. Null when neither source has one.</summary>
    [MaxLength(MaxLengthValues.Address)]
    public string? Address { get; set; }

    [MaxLength(MaxLengthValues.PostalCode)]
    public string? PostalCode { get; set; }

    /// <summary>Where the record came from. A re-import updates the fields of an imported store, never those of a <see cref="StoreSourceConstants.User"/> store.</summary>
    [Required]
    [EnumConstraint(typeof(StoreSourceConstants))]
    public StoreSourceConstants Source { get; set; } = StoreSourceConstants.Unknown;

    /// <summary>The record's id in <see cref="Source"/>: <c>node/123</c>, <c>way/456</c> or <c>relation/789</c> for OpenStreetMap, the place id for Overture. Null for a store a person added. Unique with <see cref="Source"/>.</summary>
    [MaxLength(MaxLengthValues.SourceId)]
    public string? SourceId { get; set; }

    /// <summary>Scans received for this store, rejected ones left out. Filled once a day; ranks the stores the app asks about on opening.</summary>
    [Required]
    public int ScanCount { get; set; }

    public virtual ICollection<Capture> CaptureList { get; set; } = [];
    public virtual ICollection<ScanSession> ScanSessionList { get; set; } = [];
    public virtual ICollection<PriceObservation> PriceObservationList { get; set; } = [];
    public virtual ICollection<ShelfCode> ShelfCodeList { get; set; } = [];
    public virtual ICollection<StoreSourceMatch> StoreSourceMatchList { get; set; } = [];
}
