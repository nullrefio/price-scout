using Nullref.Inflation.AdminServices.Features.Messages.Commands;
using Nullref.Inflation.AdminServices.Features.Messages.Models;
using Nullref.Inflation.AdminServices.Features.Messages.Queries;
using Swashbuckle.AspNetCore.Annotations;

namespace Nullref.Inflation.AdminApi.Controllers;

/// <summary>The inbox: what people wrote from the app, and the replies. <see cref="AppControllerBase"/> requires the administrator.</summary>
[Route($"api/v{{version:apiVersion}}/{ControllerMainPath}")]
public class MessageController : AppControllerBase
{
    internal const string ControllerMainPath = "message";
    internal const string ConversationPath = "{contributorId:guid}";
    internal const string ReadPath = "{contributorId:guid}/read";

    public MessageController(ILoggerFactory loggerFactory, IMediator mediator)
        : base(loggerFactory, mediator)
    {
    }

    [SwaggerOperation(Summary = "Every conversation, unread first and then newest, with a preview of the latest message")]
    [HttpGet]
    public async Task<ActionResult<ListItemsModel<ConversationModel>>> GetConversations()
        => Ok(await _mediator.Send(new GetConversationsInboxQuery()));

    [SwaggerOperation(Summary = "One person's messages and replies, oldest first")]
    [HttpGet(ConversationPath)]
    public async Task<ActionResult<ListItemsModel<AdminMessageModel>>> GetConversation([Required, FromRoute] Guid contributorId)
        => Ok(await _mediator.Send(new GetConversationInboxQuery(contributorId)));

    [SwaggerOperation(Summary = "Replies to a person; the app shows it the next time it checks")]
    [HttpPost(ConversationPath)]
    public async Task<ActionResult<AdminMessageModel>> CreateReply([Required, FromRoute] Guid contributorId, [Required, FromBody] ReplyModel model)
        => Created(await _mediator.Send(new CreateReplyInboxCommand(contributorId, model)));

    [SwaggerOperation(Summary = "Marks a person's messages as opened")]
    [HttpPost(ReadPath)]
    public async Task<ActionResult> UpdateRead([Required, FromRoute] Guid contributorId)
    {
        await _mediator.Send(new UpdateReadInboxCommand(contributorId));
        return NoContent();
    }
}
