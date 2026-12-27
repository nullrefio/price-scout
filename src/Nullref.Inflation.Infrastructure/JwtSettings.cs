namespace Nullref.Inflation.Infrastructure;

/// <summary>Bound from the <c>Jwt</c> configuration section. Used both to issue and to validate contributor tokens.</summary>
public class JwtSettings
{
    public string Issuer { get; set; }
    public string Audience { get; set; }
    public string SigningKey { get; set; }
    public int ExpirationDays { get; set; } = 30;
}
