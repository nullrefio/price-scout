using System.Security.Claims;

namespace Nullref.Inflation.RestApi.Middleware;

/// <summary>
/// Copies the caller's id off the validated bearer token onto the request's <see cref="IUserContextService"/>. Must run after <c>UseAuthentication()</c>. A request without a usable claim keeps <see cref="Guid.Empty"/>; rejecting it is the job of <c>[Authorize]</c>.
/// </summary>
public sealed class UserContextMiddleware
{
    private readonly RequestDelegate _next;

    public UserContextMiddleware(RequestDelegate next)
    {
        _next = next.ThrowIfArgumentNull();
    }

    public async Task Invoke(HttpContext context, IUserContextService userContext)
    {
        var value = context.User?.FindFirstValue(ClaimTypes.NameIdentifier);
        if (Guid.TryParse(value, out var userId))
            userContext.UserId = userId;

        await _next(context);
    }
}

public static class UserContextMiddlewareExtensions
{
    public static IApplicationBuilder UseUserContext(this IApplicationBuilder app)
        => app.UseMiddleware<UserContextMiddleware>();
}
