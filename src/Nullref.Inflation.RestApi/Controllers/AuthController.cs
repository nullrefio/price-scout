using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.RateLimiting;
using Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Commands;
using Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Models;
using Nullref.Inflation.RestApi.ServiceInstallers;
using Swashbuckle.AspNetCore.Annotations;

namespace Nullref.Inflation.RestApi.Controllers;

[Route($"api/v{{version:apiVersion}}/{ControllerMainPath}")]
public class AuthController : AppControllerBase
{
    internal const string ControllerMainPath = "auth";
    internal const string DevicePath = "device";

    public AuthController(ILoggerFactory loggerFactory, IMediator mediator)
        : base(loggerFactory, mediator)
    {
    }

    [SwaggerOperation(Summary = "Registers a device, or signs it in when its secret matches, and returns a token")]
    [AllowAnonymous]
    [EnableRateLimiting(RateLimiterInstaller.CredentialPolicy)]
    [HttpPost(DevicePath)]
    public async Task<ActionResult<DeviceTokenModel>> CreateDeviceToken([Required, FromBody] DeviceSignInModel model)
    {
        // The connection's address, after the forwarded-headers step has replaced the proxy's with the caller's. Never taken from the body.
        model.ClientAddress = HttpContext.Connection.RemoteIpAddress?.ToString();
        return Created(await _mediator.Send(new CreateTokenAuthCommand(model)));
    }
}
