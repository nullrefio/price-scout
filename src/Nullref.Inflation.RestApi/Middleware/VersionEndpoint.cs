using System.Globalization;
using System.Reflection;

namespace Nullref.Inflation.RestApi.Middleware;

public static class VersionEndpoint
{
    /// <summary>Says which build is running, so that an app can show it. Anonymous and not part of the API contract.</summary>
    public static void MapVersionEndpoint(this IEndpointRouteBuilder app)
    {
        var assembly = typeof(VersionEndpoint).Assembly;
        // The SDK appends the commit after a "+"; uncommitted changes do not show in it, so the build time is given too.
        var version = assembly.GetCustomAttribute<AssemblyInformationalVersionAttribute>()?.InformationalVersion ?? "?";
        var plus = version.IndexOf('+', StringComparison.Ordinal);
        if (plus >= 0 && version.Length > plus + 8)
        {
            version = version[..(plus + 8)];
        }

        var built = File.GetLastWriteTimeUtc(assembly.Location).ToString("yyyy-MM-dd HH:mm", CultureInfo.InvariantCulture);
        app.MapGet("api/{apiVersion}/version", () => Results.Ok(new { build = $"{version}, built {built} UTC" }))
            .AllowAnonymous().ExcludeFromDescription();
    }
}
