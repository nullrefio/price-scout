using Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Commands;
using Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.SupportMessage.Queries;
using Swashbuckle.AspNetCore.Annotations;

namespace Nullref.Inflation.RestApi.Controllers;

[Route($"api/v{{version:apiVersion}}/{ControllerMainPath}")]
public class SupportMessageController : AppControllerBase
{
    internal const string ControllerMainPath = "message";
    internal const string ReadPath = "read";

    public SupportMessageController(ILoggerFactory loggerFactory, IMediator mediator)
        : base(loggerFactory, mediator)
    {
    }

    [SwaggerOperation(Summary = "The caller's conversation with the administrator, oldest first")]
    [HttpGet]
    public async Task<ActionResult<SupportMessageListModel>> Get()
        => Ok(await _mediator.Send(new GetSupportMessageQuery()));

    [SwaggerOperation(Summary = "Sends the administrator a message; 429 after 10 in 24 hours")]
    [HttpPost]
    public async Task<ActionResult<SupportMessageModel>> CreateMessage([Required, FromBody] SupportMessageCreateModel model)
        => Created(await _mediator.Send(new CreateSupportMessageCommand(model)));

    [SwaggerOperation(Summary = "Marks the administrator's replies as opened")]
    [HttpPost(ReadPath)]
    public async Task<ActionResult> UpdateRead()
    {
        await _mediator.Send(new MarkReadSupportMessageCommand());
        return NoContent();
    }
}
