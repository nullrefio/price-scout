namespace Nullref.Inflation.AdminApi.Middleware;

/// <summary>
/// The one place global response headers are set. The API only ever returns JSON (or a file
/// download), so nothing it serves should be framed, sniffed or leak a referrer.
/// </summary>
public sealed class SecurityHeadersMiddleware
{
    private readonly RequestDelegate _next;

    public SecurityHeadersMiddleware(RequestDelegate next)
    {
        _next = next.ThrowIfArgumentNull();
    }

    public Task InvokeAsync(HttpContext context)
    {
        context.Response.OnStarting(() =>
        {
            var headers = context.Response.Headers;
            headers["X-Content-Type-Options"] = "nosniff";
            headers["X-Frame-Options"] = "DENY";
            headers["Referrer-Policy"] = "no-referrer";
            headers["Cross-Origin-Resource-Policy"] = "same-site";

            // Nothing here is a page: a script, frame or style from an answer is never wanted. And nothing in it, a 401 included, belongs in a shared cache.
            // The swagger page (development only) is the one exception: it needs its own scripts and styles.
            if (!context.Request.Path.StartsWithSegments("/api/swagger"))
            {
                headers["Content-Security-Policy"] = "default-src 'none'; frame-ancestors 'none'";
                headers["Cache-Control"] = "no-store";
            }

            headers["Permissions-Policy"] = "camera=(), microphone=(), geolocation=()";
            return Task.CompletedTask;
        });
        return _next(context);
    }
}

public static class SecurityHeadersMiddlewareExtensions
{
    public static IApplicationBuilder UseSecurityHeaders(this IApplicationBuilder app) => app.UseMiddleware<SecurityHeadersMiddleware>();
}
