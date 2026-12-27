namespace Nullref.Inflation.AdminServices.Features.AdminAuth.Models;

[ReadOnly(true)]
public class AdminTokenModel : AbstractValidatableModel, IModel
{
    [Required, MaxLength(2000)]
    public string Token { get; internal set; } = string.Empty;

    /// <summary>UTC.</summary>
    [Required, LocalDateTimeRange]
    public LocalDateTime ExpiresAt { get; internal set; }
}
