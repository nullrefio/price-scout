namespace Nullref.Inflation.AdminApi.Middleware;

public static class HealthEndpoints
{
    public const string Live = "/health/live";
    public const string Ready = "/health/ready";

    /// <summary>For the deployment's checks: anonymous, not rate limited, not part of the API contract. Ready also needs the database.</summary>
    public static void MapHealthEndpoints(this IEndpointRouteBuilder app)
    {
        app.MapGet(Live, () => Results.Ok()).AllowAnonymous().DisableRateLimiting().ExcludeFromDescription();
        app.MapGet(Ready, async (DataContext context) => await context.Database.CanConnectAsync() ? Results.Ok() : Results.StatusCode(StatusCodes.Status503ServiceUnavailable))
            .AllowAnonymous().DisableRateLimiting().ExcludeFromDescription();
    }
}
