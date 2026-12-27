namespace Nullref.Inflation.AdminServices.Features.AdminAuth.Models;

public class AdminSignInModel : AbstractValidatableModel, IModel
{
    public const int PasswordMaxLength = 200;

    [Required, MaxLength(PasswordMaxLength)]
    public string Password { get; set; } = string.Empty;
}
