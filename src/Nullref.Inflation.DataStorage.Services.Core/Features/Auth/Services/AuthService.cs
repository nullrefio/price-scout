using Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Services;

public interface IAuthService
{
    [CommandMethod]
    Task<DeviceTokenModel> CreateToken(DeviceSignInModel model);

    /// <returns>The caller's device id, which is registered and not blocked.</returns>
    [QueryMethod("Verify")]
    Task<Guid> VerifyCaller();
}

/// <summary>Registers a new device, or signs a known one in when its secret matches. A contributor's id is the device's id.</summary>
[ScopedLifetime]
public class AuthService : ServiceBase, IAuthService
{
    public const int DefaultExpirationDays = 30;

    private readonly JwtSettings _settings;
    private readonly DeviceRegistrationSettings _registration;
    private readonly DeviceRegistrationLimiter _limiter;

    public AuthService(IServiceConfiguration serviceConfiguration, JwtSettings settings, DeviceRegistrationSettings? registration = null, DeviceRegistrationLimiter? limiter = null)
        : base(serviceConfiguration)
    {
        _settings = settings.ThrowIfArgumentNull();
        _registration = registration ?? new DeviceRegistrationSettings { PermitLimit = 0 };
        _limiter = limiter ?? new DeviceRegistrationLimiter();
    }

    public async Task<DeviceTokenModel> CreateToken(DeviceSignInModel model)
    {
        model.Validate();

        var contributor = await Find(model.DeviceId) ?? await Register(model);

        if (!PasswordHasher.Verify(model.DeviceSecret, contributor.SecretHash))
        {
            throw new UnauthorizedException();
        }

        if (contributor.IsBlocked)
        {
            throw new ForbiddenException();
        }

        var now = CurrentDate;
        var expiresAt = new DateTime(now.Ticks - (now.Ticks % TimeSpan.TicksPerSecond), DateTimeKind.Utc)
            .AddDays(_settings.ExpirationDays > 0 ? _settings.ExpirationDays : DefaultExpirationDays);

        return new DeviceTokenModel
        {
            Token = _settings.CreateToken(contributor.Id, expiresAt),
            ContributorId = contributor.Id,
            ExpiresAt = expiresAt.ToLocalDateTime(),
        };
    }

    public Task<Guid> VerifyCaller() => GetCallerContributorId();

    private Task<DbEntity.Contributor?> Find(Guid deviceId) => _context.Contributor.AsNoTracking().FirstOrDefaultAsync(x => x.Id == deviceId);

    private async Task<DbEntity.Contributor> Register(DeviceSignInModel model)
    {
        // Before the password is hashed, which is the costly part. Only a device the server has never seen gets here, so signing in again is never counted.
        var address = string.IsNullOrWhiteSpace(model.ClientAddress) ? null : model.ClientAddress.Trim();
        if (address is not null && !_limiter.TryAcquire(address, _registration.PermitLimit, TimeSpan.FromSeconds(Math.Max(1, _registration.WindowSeconds)), CurrentDate))
        {
            _logger.LogWarning("Registration limit reached for {Address}", DeviceRegistrationLimiter.Key(address));
            throw new RegistrationLimitedException();
        }

        var contributor = new DbEntity.Contributor(model.DeviceId)
        {
            SecretHash = PasswordHasher.Hash(model.DeviceSecret),
            RegistrationAddress = address is not null && _registration.AddressRetentionDays > 0 ? address : null,
        };
        _context.Contributor.Add(contributor);
        try
        {
            await _context.SaveChangesAsync();
            return contributor;
        }
        catch (DbUpdateException)
        {
            // Two first requests from one device raced; the secret is checked against whichever won.
            _context.ChangeTracker.Clear();
            var winner = await Find(model.DeviceId);
            if (winner is null)
            {
                throw;
            }

            return winner;
        }
    }
}
