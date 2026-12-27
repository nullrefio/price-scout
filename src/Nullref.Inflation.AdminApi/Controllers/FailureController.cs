using Nullref.Inflation.AdminServices.Features.Failures.Commands;
using Nullref.Inflation.AdminServices.Features.Failures.Models;
using Nullref.Inflation.AdminServices.Features.Failures.Queries;
using Swashbuckle.AspNetCore.Annotations;

namespace Nullref.Inflation.AdminApi.Controllers;

/// <summary>
/// Captures that went to review: why, the photo that was kept, and a way to read it again. <see cref="AppControllerBase"/> requires the administrator for every route, the photo's too: the dashboard fetches it with its token and shows it from memory.
/// </summary>
[Route($"api/v{{version:apiVersion}}/{ControllerMainPath}")]
public class FailureController : AppControllerBase
{
    internal const string ControllerMainPath = "failure";
    internal const string DetailPath = "{captureId:guid}";
    internal const string PhotoPath = "{captureId:guid}/photo";
    internal const string RetryPath = "{captureId:guid}/retry";

    public FailureController(ILoggerFactory loggerFactory, IMediator mediator)
        : base(loggerFactory, mediator)
    {
    }

    [SwaggerOperation(Summary = "Captures that went to review, newest first, with the reasons the phone showed")]
    [HttpGet]
    public async Task<ActionResult<ListItemsModel<FailureModel>>> GetFailures()
        => Ok(await _mediator.Send(new GetFailuresFailureQuery()));

    [SwaggerOperation(Summary = "One failed capture in full: what the reader returned, the phone's barcodes and every model call")]
    [HttpGet(DetailPath)]
    public async Task<ActionResult<FailureDetailModel>> GetFailure([Required, FromRoute] Guid captureId)
        => Ok(await _mediator.Send(new GetFailureFailureQuery(captureId)));

    [SwaggerOperation(Summary = "The kept photo as a JPEG; download=true sends it as a file")]
    [HttpGet(PhotoPath)]
    [Produces("image/jpeg")]
    [ProducesResponseType(typeof(FileContentResult), StatusCodes.Status200OK)]
    public async Task<IActionResult> GetPhoto([Required, FromRoute] Guid captureId, [FromQuery] bool download = false)
    {
        var photo = await _mediator.Send(new GetPhotoFailureQuery(captureId));
        return download
            ? File(photo.Content, "image/jpeg", $"capture-{captureId:N}.jpg")
            : File(photo.Content, "image/jpeg");
    }

    [SwaggerOperation(Summary = "Queues a capture in review to be read again from its kept photo")]
    [HttpPost(RetryPath)]
    public async Task<ActionResult> UpdateRetry([Required, FromRoute] Guid captureId)
    {
        await _mediator.Send(new UpdateRetryFailureCommand(captureId));
        return NoContent();
    }
}
