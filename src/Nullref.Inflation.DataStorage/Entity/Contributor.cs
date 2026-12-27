using Nullref.Common.ModelBases;

namespace Nullref.Inflation.DataStorage.Entity;

/// <summary>A pseudonymous device. No name or email.</summary>
public class Contributor : AuditableEntityBase
{
    public readonly struct MaxLengthValues
    {
        public const int SecretHash = 200;

        /// <summary>Long enough for an IPv6 address in text.</summary>
        public const int RegistrationAddress = 45;
    }

    public Contributor()
    {
    }

    /// <summary>Registers a device under the id it chose for itself.</summary>
    public Contributor(Guid id) : this() => Id = id.ThrowIfEmpty();

    [PrimaryKeyExtended(clustered: false)]
    public Guid Id { get; internal set; } = Guid.NewGuid();

    [Required]
    [MaxLength(MaxLengthValues.SecretHash)]
    public string SecretHash { get; set; } = string.Empty;

    [Required]
    public bool IsBlocked { get; set; }

    /// <summary>The internet address the device registered from, kept to find mass sign-ups. Cleared after <c>DeviceRegistration:AddressRetentionDays</c>, and gone with the device when its owner deletes their data.</summary>
    [MaxLength(MaxLengthValues.RegistrationAddress)]
    public string? RegistrationAddress { get; set; }

    public virtual ICollection<Capture> CaptureList { get; set; } = [];
    public virtual ICollection<PriceObservation> PriceObservationList { get; set; } = [];
    public virtual ICollection<ScanSession> ScanSessionList { get; set; } = [];
    public virtual ICollection<SupportMessage> SupportMessageList { get; set; } = [];
}
