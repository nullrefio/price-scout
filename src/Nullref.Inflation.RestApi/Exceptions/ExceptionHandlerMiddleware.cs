using System.Diagnostics;
using System.Net;
using System.Net.Mime;
using Microsoft.Extensions.Options;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Nullref.Inflation.RestApi.Controllers;

namespace Nullref.Inflation.RestApi.Exceptions;

/// <summary>
/// Custom exception handling middleware that is responsible for catching specific exceptions and handling
/// them by transforming the HTTP response. Exception types not caught here will be picked up by the default
/// exception handler and converted to an HTTP 500 internal server error.
/// </summary>
public sealed class ExceptionHandlerMiddleware : LoggerContainer
{
    private readonly RequestDelegate _next;
    private readonly IDictionary<int, ClientErrorData> _clientErrorMapping;

    public ExceptionHandlerMiddleware(RequestDelegate next, ILoggerFactory loggerFactory, IOptions<ApiBehaviorOptions> options)
        : base(loggerFactory)
    {
        _next = next;
        ArgumentNullException.ThrowIfNull(options.Value.ClientErrorMapping);
        _clientErrorMapping = options.Value.ClientErrorMapping;
    }

    public async Task InvokeAsync(HttpContext context)
    {
        try
        {
            await _next(context);
        }
        catch (EntityNotFoundException e)
        {
            await ProcessException(context, e);
        }
        catch (EntityInUseException e)
        {
            await ProcessException(context, e);
        }
        catch (EntityExistsException e)
        {
            await ProcessException(context, new EntityInUseException(e.Message));
        }
        catch (ShelfException e)
        {
            await ProcessException(context, e);
        }
        catch (RequestValidationException e)
        {
            await ProcessException(context, e);
        }
        catch (UnauthorizedException e)
        {
            await ProcessException(context, e);
        }
        catch (UnauthorizedAccessException e)
        {
            await ProcessException(context, e);
        }
        catch (ForbiddenException e)
        {
            await ProcessException(context, e);
        }
        catch (InvalidTokenException e)
        {
            await ProcessException(context, e);
        }
        catch (Exception e) when (e is ArgumentException or SystemException)
        {
            await ProcessException(context, e, HttpStatusCode.InternalServerError);
        }
        catch (Exception e)
        {
            _logger.LogError(e, "Unhandled {ExceptionType} {TraceId}", e.GetType().Name, TraceId(context));
            if (context.Response.HasStarted)
            {
                throw;
            }

            context.Response.StatusCode = (int)HttpStatusCode.InternalServerError;
            await WriteError(context);
        }
    }

    /// <summary>What a person quotes to have the matching log lines found.</summary>
    private static string TraceId(HttpContext context) => Activity.Current?.Id ?? context.TraceIdentifier;

    private Task ProcessException(HttpContext context, ShelfException exception)
    {
        _logger.LogWarning("Shelf photo refused {Code} {TraceId}", exception.Code, TraceId(context));
        context.Response.StatusCode = exception.Status;
        return WriteJsonResponse(context, new ErrorMessageResponseModel
        {
            Title = exception.Message,
            Type = string.Empty,
            Status = exception.Status,
            TraceId = TraceId(context),
            Code = exception.Code,
            ErrorMessage = exception.Message,
        });
    }

    private Task WriteError(HttpContext context) => WriteJsonResponse(context, new ValidationResponseModel
    {
        Title = _clientErrorMapping[StatusCodes.Status500InternalServerError]?.Title,
        Type = _clientErrorMapping[StatusCodes.Status500InternalServerError]?.Link,
        Status = StatusCodes.Status500InternalServerError,
        TraceId = TraceId(context),
        Code = "server_error",
    });

    private Task ProcessException(HttpContext context, UnauthorizedException exception)
        => ProcessException(context, exception, HttpStatusCode.Unauthorized);

    private Task ProcessException(HttpContext context, EntityNotFoundException exception)
        => ProcessException(context, exception, HttpStatusCode.NotFound);

    private Task ProcessException(HttpContext context, ForbiddenException exception)
        => ProcessException(context, exception, HttpStatusCode.Forbidden);

    private Task ProcessException(HttpContext context, InvalidTokenException exception)
    {
        _logger.LogDebug(exception, "Handled {ExceptionType}", exception.GetType().Name);
        context.Response.StatusCode = (int)HttpStatusCode.Locked;
        return WriteJsonResponse(context, new ValidationResponseModel
        {
            Title = exception.Message,
            Type = string.Empty,
            Status = (int)HttpStatusCode.Locked,
            TraceId = Activity.Current?.Id ?? context.TraceIdentifier
        });
    }

    private Task ProcessException(HttpContext context, EntityInUseException exception)
    {
        _logger.LogDebug(exception, "Handled {ExceptionType}", exception.GetType().Name);
        context.Response.StatusCode = (int)HttpStatusCode.Conflict;
        return WriteJsonResponse(context, new ErrorMessageResponseModel
        {
            Title = _clientErrorMapping[context.Response.StatusCode]?.Title,
            Type = _clientErrorMapping[context.Response.StatusCode]?.Link,
            Status = context.Response.StatusCode,
            TraceId = Activity.Current?.Id ?? context.TraceIdentifier,
            ErrorMessage = exception.Message
        });
    }

    private Task ProcessException(HttpContext context, RequestValidationException exception)
    {
        _logger.LogDebug(exception, "Handled {ExceptionType}", exception.GetType().Name);
        context.Response.StatusCode = (int)HttpStatusCode.UnprocessableEntity;
        return WriteJsonResponse(context, new UnprocessableEntityResponseModel
        {
            Title = _clientErrorMapping[context.Response.StatusCode]?.Title,
            Type = _clientErrorMapping[context.Response.StatusCode]?.Link,
            Status = context.Response.StatusCode,
            TraceId = Activity.Current?.Id ?? context.TraceIdentifier,
            Errors = ValidationErrors.CamelCase(exception.Errors),
        });
    }

    private Task ProcessException(HttpContext context, UnauthorizedAccessException exception)
    {
        _logger.LogDebug(exception, "Handled {ExceptionType}", exception.GetType().Name);
        context.Response.StatusCode = (int)HttpStatusCode.Unauthorized;
        return WriteJsonResponse(context, new ErrorMessageResponseModel
        {
            Title = _clientErrorMapping[context.Response.StatusCode]?.Title,
            Type = _clientErrorMapping[context.Response.StatusCode]?.Link,
            Status = context.Response.StatusCode,
            TraceId = Activity.Current?.Id ?? context.TraceIdentifier,
            ErrorMessage = exception.Message
        });
    }

    private Task ProcessException(HttpContext context, Exception exception, HttpStatusCode statusCode)
    {
        if (statusCode == HttpStatusCode.InternalServerError)
            _logger.LogError(exception, "Unhandled {ExceptionType} {TraceId}", exception.GetType().Name, TraceId(context));
        else
            _logger.LogDebug(exception, "Handled {ExceptionType}", exception.GetType().Name);
        if (!context.Response.HasStarted)
        {
            context.Response.StatusCode = (int)statusCode;
        }
        return WriteJsonResponse(context, new ValidationResponseModel
        {
            Title = _clientErrorMapping[context.Response.StatusCode]?.Title,
            Type = _clientErrorMapping[context.Response.StatusCode]?.Link,
            Status = context.Response.StatusCode,
            TraceId = TraceId(context),
            Code = statusCode == HttpStatusCode.InternalServerError ? "server_error" : null,
        });
    }

    /// <summary>Written with the web defaults, so that the members are camelCase like every other response.</summary>
    private static Task WriteJsonResponse<TResponseBody>(HttpContext context, TResponseBody body)
        => context.Response.WriteAsJsonAsync(body, body!.GetType(), context.RequestAborted);
}

public static class ExceptionHandlerMiddlewareExtensions
{
    public static void ConfigureExceptionHandler(this IApplicationBuilder app) => app.UseMiddleware<ExceptionHandlerMiddleware>();
}
