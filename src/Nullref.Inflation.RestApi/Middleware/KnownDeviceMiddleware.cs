using Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Services;
using Serilog;

namespace Nullref.Inflation.RestApi.Middleware;

/// <summary>
/// Admits a signed-in request only while its device is registered and not blocked, so a block takes effect before the token expires, and names the device on the request's log line. Must run after <c>UseUserContext()</c>. Anonymous requests pass through.
/// </summary>
public sealed class KnownDeviceMiddleware
{
    private readonly RequestDelegate _next;

    public KnownDeviceMiddleware(RequestDelegate next)
    {
        _next = next.ThrowIfArgumentNull();
    }

    public async Task Invoke(HttpContext context, IAuthService auth, IDiagnosticContext log)
    {
        if (context.User?.Identity?.IsAuthenticated == true)
            log.Set("DeviceId", await auth.VerifyCaller());

        await _next(context);
    }
}

public static class KnownDeviceMiddlewareExtensions
{
    public static IApplicationBuilder UseKnownDevice(this IApplicationBuilder app)
        => app.UseMiddleware<KnownDeviceMiddleware>();
}
