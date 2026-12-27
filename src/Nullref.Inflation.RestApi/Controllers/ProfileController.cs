using Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Commands;
using Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Queries;
using Swashbuckle.AspNetCore.Annotations;

namespace Nullref.Inflation.RestApi.Controllers;

[Route($"api/v{{version:apiVersion}}/{ControllerMainPath}")]
public class ProfileController : AppControllerBase
{
    internal const string ControllerMainPath = "profile";
    internal const string PriceChangePath = "price-change";
    internal const string ChangeIdPath = "change-id";

    public ProfileController(ILoggerFactory loggerFactory, IMediator mediator)
        : base(loggerFactory, mediator)
    {
    }

    [SwaggerOperation(Summary = "The caller's sign-up date and capture counts")]
    [HttpGet]
    public async Task<ActionResult<ProfileModel>> Get()
        => Ok(await _mediator.Send(new GetProfileQuery()));

    [SwaggerOperation(Summary = "How prices have changed for the products the caller has sent")]
    [HttpGet(PriceChangePath)]
    public async Task<ActionResult<PriceChangeListModel>> GetPriceChange()
        => Ok(await _mediator.Send(new GetPriceChangeProfileQuery()));

    [SwaggerOperation(Summary = "Answers 204 when the caller may take a new ID (a new account), and 429 when this one is under a day old")]
    [HttpPost(ChangeIdPath)]
    public async Task<ActionResult> ExecuteIdChangeCheck()
    {
        await _mediator.Send(new CheckIdChangeProfileQuery());
        return NoContent();
    }

    [SwaggerOperation(Summary = "Removes the caller's account and everything recorded under it")]
    [HttpDelete]
    public async Task<ActionResult> Delete()
    {
        await _mediator.Send(new DeleteProfileCommand());
        return NoContent();
    }
}
