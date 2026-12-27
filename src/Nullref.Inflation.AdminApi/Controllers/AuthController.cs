using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.RateLimiting;
using Nullref.Inflation.AdminServices.Features.AdminAuth.Commands;
using Nullref.Inflation.AdminServices.Features.AdminAuth.Models;
using Nullref.Inflation.AdminApi.ServiceInstallers;
using Swashbuckle.AspNetCore.Annotations;

namespace Nullref.Inflation.AdminApi.Controllers;

[Route($"api/v{{version:apiVersion}}/{ControllerMainPath}")]
public class AuthController : AppControllerBase
{
    internal const string ControllerMainPath = "auth";
    internal const string TokenPath = "token";

    public AuthController(ILoggerFactory loggerFactory, IMediator mediator)
        : base(loggerFactory, mediator)
    {
    }

    [SwaggerOperation(Summary = "Signs an administrator in with the configured password and returns an admin token")]
    [AllowAnonymous]
    [EnableRateLimiting(RateLimiterInstaller.CredentialPolicy)]
    [HttpPost(TokenPath)]
    public async Task<ActionResult<AdminTokenModel>> CreateToken([Required, FromBody] AdminSignInModel model)
        => Created(await _mediator.Send(new CreateTokenAdminAuthCommand(model)));
}
