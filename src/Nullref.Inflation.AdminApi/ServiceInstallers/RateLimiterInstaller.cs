using System.Reflection;
using System.Threading.RateLimiting;

namespace Nullref.Inflation.AdminApi.ServiceInstallers;

public class RateLimiterSettings
{
    public int PermitLimit { get; set; } = 300;
    public int WindowSeconds { get; set; } = 60;

    /// <summary>Per-IP permits per window for <see cref="RateLimiterInstaller.CredentialPolicy"/>.</summary>
    public int CredentialPermitLimit { get; set; } = 10;

    /// <summary>Sign-in attempts per hour from all addresses together.</summary>
    public int SignInPerHourLimit { get; set; } = 60;
}

public class RateLimiterInstaller : ServiceInstallerBase
{
    /// <summary>The named policy on the sign-in, tight because one password guards everything.</summary>
    public const string CredentialPolicy = "credential";

    public override void InstallServices(IServiceCollection services, IConfiguration configuration, Dictionary<string, string> bag, params Assembly[] assemblies)
    {
        var settings = configuration.GetSection("RateLimiting").Get<RateLimiterSettings>() ?? new RateLimiterSettings();

        services.AddRateLimiter(options =>
        {
            options.RejectionStatusCode = StatusCodes.Status429TooManyRequests;
            options.GlobalLimiter = PartitionedRateLimiter.CreateChained(
                PartitionedRateLimiter.Create<HttpContext, string>(httpContext => Window(httpContext, settings.PermitLimit, settings.WindowSeconds)),
                PartitionedRateLimiter.Create<HttpContext, string>(httpContext => SignInHourlyCap(httpContext, settings.SignInPerHourLimit)));
            options.AddPolicy(CredentialPolicy, httpContext => Window(httpContext, settings.CredentialPermitLimit, settings.WindowSeconds));
        });
    }

    /// <summary>
    /// One budget for every caller together, because the per-IP limit alone lets a botnet try 10 passwords a minute from each address.
    /// The cost is that someone hammering the sign-in can lock the administrator out until the hour is up.
    /// </summary>
    private static RateLimitPartition<string> SignInHourlyCap(HttpContext context, int permitLimit)
        => context.Request.Path.StartsWithSegments("/api") && context.Request.Path.Value!.EndsWith("/auth/token", StringComparison.OrdinalIgnoreCase)
            ? RateLimitPartition.GetFixedWindowLimiter("sign-in", _ => new FixedWindowRateLimiterOptions { PermitLimit = permitLimit, Window = TimeSpan.FromHours(1), QueueLimit = 0 })
            : RateLimitPartition.GetNoLimiter("other");

    private static RateLimitPartition<string> Window(HttpContext context, int permitLimit, int windowSeconds)
        => RateLimitPartition.GetFixedWindowLimiter(
            partitionKey: context.Connection.RemoteIpAddress?.ToString() ?? "unknown",
            factory: _ => new FixedWindowRateLimiterOptions { PermitLimit = permitLimit, Window = TimeSpan.FromSeconds(windowSeconds), QueueLimit = 0 });
}
