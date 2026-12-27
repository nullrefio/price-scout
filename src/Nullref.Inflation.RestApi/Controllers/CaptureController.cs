using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Commands;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Queries;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Utilities;
using Microsoft.AspNetCore.RateLimiting;
using Nullref.Inflation.RestApi.Models;
using Nullref.Inflation.RestApi.ServiceInstallers;
using Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Commands;
using Nullref.Inflation.DataStorage.Services.Core.Features.CodeBridge.Models;
using Swashbuckle.AspNetCore.Annotations;

namespace Nullref.Inflation.RestApi.Controllers;

[Route($"api/v{{version:apiVersion}}/{ControllerMainPath}")]
public class CaptureController : AppControllerBase
{
    internal const string ControllerMainPath = "capture";
    internal const string CapturePath = "{captureId:guid}";

    /// <summary>
    /// Well above the photo limit: a request over this is cut off mid-upload, which a client cannot tell from a lost connection, whereas a photo under it gets a 422.
    /// </summary>
    private const int MaxRequestBytes = 3 * CaptureService.PhotoMaxBytes;

    public CaptureController(ILoggerFactory loggerFactory, IMediator mediator)
        : base(loggerFactory, mediator)
    {
    }

    [SwaggerOperation(Summary = "Uploads a capture: a shelf-label photo, a scanned barcode with typed values, or both")]
    [Consumes("multipart/form-data")]
    [RequestSizeLimit(MaxRequestBytes)]
    [RequestFormLimits(MultipartBodyLengthLimit = MaxRequestBytes)]
    [EnableRateLimiting(RateLimiterInstaller.UploadPolicy)]
    [HttpPost]
    public async Task<ActionResult<CaptureModel>> CreateCapture([Required, FromForm] CaptureCreateFormModel form)
        => Created(await _mediator.Send(new CreateCaptureCommand(form.ToModel(), await ReadPhoto(form.Photo))));

    [SwaggerOperation(Summary = "Reads a photo of a shelf: one waiting capture per readable price tag")]
    [Consumes("multipart/form-data")]
    [RequestSizeLimit(MaxRequestBytes)]
    [RequestFormLimits(MultipartBodyLengthLimit = MaxRequestBytes)]
    [EnableRateLimiting(RateLimiterInstaller.UploadPolicy)]
    [HttpPost("shelf")]
    public async Task<ActionResult<ShelfResultModel>> CreateShelf([Required, FromForm] ShelfCreateFormModel form)
    {
        if (form.Photo?.Length > CaptureService.PhotoMaxBytes)
        {
            throw new ShelfException(ShelfException.PhotoTooLarge, StatusCodes.Status413PayloadTooLarge, "Send a photo of at most 25 MB.");
        }

        return Ok(await _mediator.Send(new CreateShelfCommand(form.ToModel(), await ReadPhoto(form.Photo))));
    }

    [SwaggerOperation(Summary = "Reports the UPC the phone read on the shop's page for a code on a captured tag")]
    [HttpPost("code-bridge")]
    public async Task<ActionResult<CodeBridgeModel>> CreateCodeBridge([Required, FromBody] CodeBridgeReportModel model)
        => Ok(await _mediator.Send(new ReportCodeBridgeCommand(model)));

    [SwaggerOperation(Summary = "Lists the caller's captures, newest first")]
    [HttpGet]
    public async Task<ActionResult<PaginatedResponseModel<CaptureModel>>> Get([Required, FromQuery] CaptureListQueryModel query)
        => Ok(await _mediator.Send(new GetCaptureQuery(query)));

    [SwaggerOperation(Summary = "Gets one of the caller's captures")]
    [HttpGet(CapturePath)]
    public async Task<ActionResult<CaptureModel>> GetById([Required, FromRoute] Guid captureId)
        => Ok(await _mediator.Send(new FindCaptureQuery(captureId)));

    [SwaggerOperation(Summary = "Corrects a capture that needs review and queues it again")]
    [HttpPut(CapturePath)]
    public async Task<ActionResult<CaptureModel>> Update([Required, FromRoute] Guid captureId, [Required, FromBody] CaptureUpdateModel model)
        => Ok(await _mediator.Send(new UpdateCaptureCommand(captureId, model)));

    [SwaggerOperation(Summary = "Discards a capture that has not been recorded, with its photo")]
    [HttpDelete(CapturePath)]
    public async Task<ActionResult> Delete([Required, FromRoute] Guid captureId)
    {
        await _mediator.Send(new DeleteCaptureCommand(captureId));
        return NoContent();
    }

    /// <summary>The file's content only; the name the client gave it is never used.</summary>
    private static async Task<byte[]> ReadPhoto(IFormFile? photo)
    {
        if (photo is null)
        {
            return [];
        }

        if (photo.Length == 0)
        {
            throw new RequestValidationException("Photo", "The photo is empty.");
        }

        if (photo.Length > CaptureService.PhotoMaxBytes)
        {
            throw new RequestValidationException("Photo", "The photo is larger than 25 MB.");
        }

        var content = new MemoryStream((int)photo.Length);
        await photo.CopyToAsync(content);
        return content.ToArray();
    }
}
