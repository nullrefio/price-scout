using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using Microsoft.IdentityModel.Tokens;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Utilities;

public static class Extensions
{
    /// <summary>A locally signed bearer token whose <see cref="ClaimTypes.NameIdentifier"/> is the contributor.</summary>
    public static string CreateToken(this JwtSettings settings, Guid contributorId, DateTime expiresAtUtc)
    {
        Claim[] claims =
        [
            new(ClaimTypes.NameIdentifier, contributorId.ToString()),
            new(JwtRegisteredClaimNames.Jti, Guid.NewGuid().ToString()),
        ];
        var key = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(settings.SigningKey));
        var token = new JwtSecurityToken(settings.Issuer, settings.Audience, claims, expires: expiresAtUtc, signingCredentials: new SigningCredentials(key, SecurityAlgorithms.HmacSha256));
        return new JwtSecurityTokenHandler().WriteToken(token);
    }
}
