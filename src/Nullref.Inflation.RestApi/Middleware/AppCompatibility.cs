using System.Globalization;
using Nullref.Inflation.DataStorage.Services.Core.Features.Compatibility;
using Nullref.Inflation.DataStorage.Services.Core.Features.Compatibility.Services;

namespace Nullref.Inflation.RestApi.Middleware;

/// <summary>
/// Refuses, with 426, a request from an app too old for this API. A request that names no level passes: apps built before levels existed send none. Runs before authentication, so that the answer does not depend on who is asking.
/// </summary>
public static class AppCompatibility
{
    private const string CheckPath = "/app/compatibility";

    public static IApplicationBuilder UseAppCompatibility(this IApplicationBuilder app)
        => app.Use(async (context, next) =>
        {
            var path = context.Request.Path.Value ?? string.Empty;
            if (path.StartsWith("/api/", StringComparison.OrdinalIgnoreCase)
                && !path.EndsWith(CheckPath, StringComparison.OrdinalIgnoreCase)
                && !path.EndsWith("/version", StringComparison.OrdinalIgnoreCase)
                && int.TryParse(context.Request.Headers[ApiCompatibility.LevelHeader], NumberStyles.None, CultureInfo.InvariantCulture, out var level))
            {
                var minimum = await MinimumLevel(context);
                if (level < minimum)
                {
                    context.Response.StatusCode = StatusCodes.Status426UpgradeRequired;
                    await context.Response.WriteAsJsonAsync(new { code = ApiCompatibility.UpdateRequiredCode, errorMessage = "This version of the app is too old. Please update.", minLevel = minimum });
                    return;
                }
            }

            await next();
        });

    /// <summary>The route the app asks. Open to everyone and not part of the API contract.</summary>
    public static void MapCompatibilityEndpoint(this IEndpointRouteBuilder app)
        => app.MapGet("api/{apiVersion}" + CheckPath, async (ICompatibilityService service, HttpContext context) =>
            {
                context.Response.Headers.CacheControl = "public, max-age=60";
                return Results.Ok(await service.Get());
            })
            .AllowAnonymous().ExcludeFromDescription();

    private static async Task<int> MinimumLevel(HttpContext context)
    {
        try
        {
            return (await context.RequestServices.GetRequiredService<ICompatibilityService>().Get()).MinLevel;
        }
        catch (Exception ex) when (ex is not OperationCanceledException)
        {
            // Unable to tell: the request goes on, and fails for its own reasons if the database is down.
            context.RequestServices.GetRequiredService<ILoggerFactory>().CreateLogger(typeof(AppCompatibility)).LogWarning(ex, "The minimum app level could not be read");
            return 0;
        }
    }
}
