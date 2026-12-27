using Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Services;

public interface IRegistrationAddressCleaner
{
    /// <summary>Clears the registering address of every device registered longer ago than the retention period.</summary>
    /// <returns>How many devices lost their address.</returns>
    Task<int> Clear(CancellationToken cancellationToken = default);
}

[ScopedLifetime]
public class RegistrationAddressCleaner : ServiceBase, IRegistrationAddressCleaner
{
    private readonly DeviceRegistrationSettings _settings;

    public RegistrationAddressCleaner(IServiceConfiguration serviceConfiguration, DeviceRegistrationSettings? settings = null)
        : base(serviceConfiguration)
    {
        _settings = settings ?? new DeviceRegistrationSettings();
    }

    public async Task<int> Clear(CancellationToken cancellationToken = default)
    {
        // Retention zero or less means no address is ever recorded, so any left over from before is cleared at once.
        var cutoff = _settings.AddressRetentionDays > 0 ? CurrentDate.AddDays(-_settings.AddressRetentionDays) : DateTime.MaxValue;

        // Loaded and saved rather than one UPDATE: each hourly pass only meets the devices that aged out since the last one.
        var due = await _context.Contributor
            .Where(x => x.RegistrationAddress != null && x.CreatedTimestamp < cutoff)
            .ToListAsync(cancellationToken);
        foreach (var contributor in due)
        {
            contributor.RegistrationAddress = null;
        }

        await _context.SaveChangesAsync(cancellationToken);
        return due.Count;
    }
}
