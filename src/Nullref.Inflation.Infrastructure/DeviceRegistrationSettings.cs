namespace Nullref.Inflation.Infrastructure;

/// <summary>Bound from the <c>DeviceRegistration</c> configuration section: how fast one internet address may register new devices, and how long the address is kept.</summary>
public class DeviceRegistrationSettings
{
    public const string SectionKey = "DeviceRegistration";

    /// <summary>New devices one address may register per <see cref="WindowSeconds"/>. Only a brand-new device id counts; a known device signing in again does not. Zero or less turns the limit off.</summary>
    public int PermitLimit { get; set; } = 1;

    public int WindowSeconds { get; set; } = 60;

    /// <summary>
    /// How many days the registering address is kept with the device. Zero or less: it is not recorded at all.
    /// The privacy page (<c>wwwroot/privacy.html</c>) and the app's privacy text (<c>privacyKeepBody</c> in every <c>app_*.arb</c>) name this number: change them together.
    /// </summary>
    public int AddressRetentionDays { get; set; } = 30;
}
