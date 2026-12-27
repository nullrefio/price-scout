namespace Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Models;

[ReadOnly(true)]
public class DeviceTokenModel : AbstractValidatableModel, IModel
{
    [Required, MaxLength(2000)]
    public string Token { get; internal set; } = string.Empty;

    [Required]
    public Guid ContributorId { get; internal set; }

    /// <summary>UTC.</summary>
    [Required, LocalDateTimeRange]
    public LocalDateTime ExpiresAt { get; internal set; }
}
