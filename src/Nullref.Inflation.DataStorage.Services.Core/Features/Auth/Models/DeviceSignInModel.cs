using System.Text.Json.Serialization;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Models;

/// <summary>A device registering, or signing in again, with the id and secret it made for itself.</summary>
public class DeviceSignInModel : AbstractValidatableModel, IModel
{
    public const int SecretMinLength = 16;
    public const int SecretMaxLength = 200;

    [Required]
    public Guid DeviceId { get; set; }

    [Required, MinLength(SecretMinLength), MaxLength(SecretMaxLength)]
    public string DeviceSecret { get; set; } = string.Empty;

    /// <summary>The caller's internet address, set by the API from the connection. Never read from the request body.</summary>
    [JsonIgnore]
    public string? ClientAddress { get; set; }
}
