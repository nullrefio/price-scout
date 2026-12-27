using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using Microsoft.IdentityModel.Tokens;

namespace Nullref.Inflation.AdminServices.Features.AdminAuth.Utilities;

public static class Extensions
{
    /// <summary>A bearer token for the admin API, with the admin role and no contributor id. <paramref name="settings"/> are the admin host's own.</summary>
    public static string CreateAdminToken(this JwtSettings settings, DateTime expiresAtUtc)
    {
        Claim[] claims =
        [
            new(ClaimTypes.Role, AdminSettings.Role),
            new(JwtRegisteredClaimNames.Jti, Guid.NewGuid().ToString()),
        ];
        var key = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(settings.SigningKey));
        var token = new JwtSecurityToken(settings.Issuer, settings.Audience, claims, expires: expiresAtUtc, signingCredentials: new SigningCredentials(key, SecurityAlgorithms.HmacSha256));
        return new JwtSecurityTokenHandler().WriteToken(token);
    }
}
