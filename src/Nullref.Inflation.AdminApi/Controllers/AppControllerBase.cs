using System.Net.Mime;
using Microsoft.AspNetCore.Authorization;

namespace Nullref.Inflation.AdminApi.Controllers;

/// <summary>
/// The base every controller derives from. An action builds the generated query or command for its service method and sends it: no service injected directly, no business logic, no try/catch. Controllers carry no caller id; services read it from the user context.
/// </summary>
[Authorize]
[ApiController]
[ApiVersion("1")]
[Consumes(MediaTypeNames.Application.Json)]
[Produces(MediaTypeNames.Application.Json)]
[ResponseCache(NoStore = true)]
public abstract class AppControllerBase : ControllerBase
{
    protected readonly ILogger _logger;
    protected readonly IMediator _mediator;

    protected AppControllerBase(ILoggerFactory loggerFactory, IMediator mediator)
    {
        _logger = loggerFactory.ThrowIfArgumentNull().CreateLogger(GetType().Name);
        _mediator = mediator.ThrowIfArgumentNull();
    }

    /// <summary>A 201 carrying the created resource, which is what the <c>Create</c> action-name convention in <see cref="DefaultApiResponses"/> documents.</summary>
    protected ObjectResult Created<T>(T value) => StatusCode(StatusCodes.Status201Created, value);
}
