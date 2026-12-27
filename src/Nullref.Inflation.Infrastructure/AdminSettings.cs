namespace Nullref.Inflation.Infrastructure;

/// <summary>Bound from the <c>Admin</c> configuration section of the admin API: the one password of the platform administrator. With no password, sign-in is off.</summary>
public class AdminSettings
{
    public const string Role = "admin";

    public const int MinPasswordLength = 12;

    public string Password { get; set; } = string.Empty;

    public int TokenHours { get; set; } = 8;
}
