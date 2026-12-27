using Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Queries;
using Swashbuckle.AspNetCore.Annotations;

namespace Nullref.Inflation.RestApi.Controllers;

[Route($"api/v{{version:apiVersion}}/{ControllerMainPath}")]
public class ScanSessionController : AppControllerBase
{
    internal const string ControllerMainPath = "scan-session";

    public ScanSessionController(ILoggerFactory loggerFactory, IMediator mediator)
        : base(loggerFactory, mediator)
    {
    }

    [SwaggerOperation(Summary = "Lists the caller's visits to stores, newest first")]
    [HttpGet]
    public async Task<ActionResult<PaginatedResponseModel<ScanSessionModel>>> Get([Required, FromQuery] ScanSessionListQueryModel query)
        => Ok(await _mediator.Send(new GetScanSessionQuery(query)));
}
