using System.Reflection;
using System.Threading.RateLimiting;

namespace Nullref.Inflation.RestApi.ServiceInstallers;

public class RateLimiterSettings
{
    public int PermitLimit { get; set; } = 300;
    public int WindowSeconds { get; set; } = 60;
    public int QueueLimit { get; set; }

    /// <summary>Per-IP permits per window for <see cref="RateLimiterInstaller.CredentialPolicy"/>.</summary>
    public int CredentialPermitLimit { get; set; } = 30;

    /// <summary>Per-IP photo uploads per second for <see cref="RateLimiterInstaller.UploadPolicy"/>.</summary>
    public int UploadPermitLimit { get; set; } = 2;

    /// <summary>Requests per <see cref="GlobalWindowSeconds"/> the whole API answers, from everybody together: a last resort against a flood from many addresses. Zero or less turns it off.</summary>
    public int GlobalPermitLimit { get; set; } = 50;

    public int GlobalWindowSeconds { get; set; } = 1;
}

public class RateLimiterInstaller : ServiceInstallerBase
{
    /// <summary>The named policy on the anonymous sign-in endpoint, where each request costs a password hash.</summary>
    public const string CredentialPolicy = "credential";

    /// <summary>The named policy on the photo upload endpoints: each one costs about 2 MB of bandwidth and an image decode.</summary>
    public const string UploadPolicy = "upload";

    public override void InstallServices(IServiceCollection services, IConfiguration configuration, Dictionary<string, string> bag, params Assembly[] assemblies)
    {
        var settings = configuration.GetSection("RateLimiting").Get<RateLimiterSettings>() ?? new RateLimiterSettings();

        services.AddRateLimiter(options =>
        {
            options.RejectionStatusCode = StatusCodes.Status429TooManyRequests;
            // Both must allow a request: the address's own allowance, then the shared cap. A rejection by either is a 429. The health checks are never limited, or a flood would take the container down with it.
            options.GlobalLimiter = PartitionedRateLimiter.CreateChained(
                PartitionedRateLimiter.Create<HttpContext, string>(httpContext => IsHealthCheck(httpContext)
                    ? RateLimitPartition.GetNoLimiter("health")
                    : Window(httpContext, settings.PermitLimit, settings.QueueLimit, settings.WindowSeconds)),
                PartitionedRateLimiter.Create<HttpContext, string>(httpContext => IsHealthCheck(httpContext) || settings.GlobalPermitLimit <= 0
                    ? RateLimitPartition.GetNoLimiter("health")
                    : RateLimitPartition.GetFixedWindowLimiter("all", _ => new FixedWindowRateLimiterOptions
                    {
                        PermitLimit = settings.GlobalPermitLimit,
                        Window = TimeSpan.FromSeconds(Math.Max(1, settings.GlobalWindowSeconds)),
                        QueueLimit = 0,
                    })));
            options.AddPolicy(CredentialPolicy, httpContext => Window(httpContext, settings.CredentialPermitLimit, 0, settings.WindowSeconds));
            // A one-second window, so the limit is a rate: at most 2 uploads in any one second from one address, the rest get a 429.
            options.AddPolicy(UploadPolicy, httpContext => Window(httpContext, settings.UploadPermitLimit, 0, 1));
        });
    }

    private static bool IsHealthCheck(HttpContext context) => context.Request.Path.StartsWithSegments("/health");

    private static RateLimitPartition<string> Window(HttpContext context, int permitLimit, int queueLimit, int windowSeconds)
        => RateLimitPartition.GetFixedWindowLimiter(
            partitionKey: context.Connection.RemoteIpAddress?.ToString() ?? "unknown",
            factory: _ => new FixedWindowRateLimiterOptions
            {
                PermitLimit = permitLimit,
                Window = TimeSpan.FromSeconds(windowSeconds),
                QueueProcessingOrder = QueueProcessingOrder.OldestFirst,
                QueueLimit = queueLimit,
            });
}
