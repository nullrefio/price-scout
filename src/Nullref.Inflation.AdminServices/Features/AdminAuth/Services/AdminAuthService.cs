using System.Security.Cryptography;
using System.Text;
using Nullref.Inflation.AdminServices.Features.AdminAuth.Models;
using Nullref.Inflation.AdminServices.Features.AdminAuth.Utilities;

namespace Nullref.Inflation.AdminServices.Features.AdminAuth.Services;

public interface IAdminAuthService
{
    [CommandMethod]
    Task<AdminTokenModel> CreateToken(AdminSignInModel model);
}

/// <summary>Signs an administrator in with the configured password. It touches no table, so it is not a <see cref="ServiceBase"/>.</summary>
[ScopedLifetime]
public class AdminAuthService : LoggerContainer, IAdminAuthService
{
    private readonly JwtSettings _jwtSettings;
    private readonly AdminSettings _adminSettings;
    private readonly IDateService _dateService;

    public AdminAuthService(ILoggerFactory loggerFactory, JwtSettings jwtSettings, AdminSettings adminSettings, IDateService dateService)
        : base(loggerFactory)
    {
        _jwtSettings = jwtSettings.ThrowIfArgumentNull();
        _adminSettings = adminSettings.ThrowIfArgumentNull();
        _dateService = dateService.ThrowIfArgumentNull();
    }

    public Task<AdminTokenModel> CreateToken(AdminSignInModel model)
    {
        model.Validate();

        if (_adminSettings.Password.Length < AdminSettings.MinPasswordLength)
        {
            _logger.LogWarning("Admin sign-in refused: Admin:Password is not configured");
            throw new UnauthorizedException();
        }

        // Hashed first, so that the comparison takes the same time whatever the length of the guess.
        if (!CryptographicOperations.FixedTimeEquals(Hash(model.Password), Hash(_adminSettings.Password)))
        {
            _logger.LogWarning("Admin sign-in refused: wrong password");
            throw new UnauthorizedException();
        }

        var now = _dateService.CurrentDate;
        var expiresAt = new DateTime(now.Ticks - (now.Ticks % TimeSpan.TicksPerSecond), DateTimeKind.Utc)
            .AddHours(Math.Max(1, _adminSettings.TokenHours));

        _logger.LogInformation("Admin signed in");
        return Task.FromResult(new AdminTokenModel
        {
            Token = _jwtSettings.CreateAdminToken(expiresAt),
            ExpiresAt = expiresAt.ToLocalDateTime(),
        });
    }

    private static byte[] Hash(string value) => SHA256.HashData(Encoding.UTF8.GetBytes(value));
}
