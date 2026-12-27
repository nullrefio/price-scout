using Nullref.Inflation.DataStorage.Services.Core.Features.Trends.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Trends.Queries;
using Nullref.Inflation.DataStorage.Services.Core.Models;
using Swashbuckle.AspNetCore.Annotations;

namespace Nullref.Inflation.RestApi.Controllers;

[Route($"api/v{{version:apiVersion}}/{ControllerMainPath}")]
public class TrendsController : AppControllerBase
{
    internal const string ControllerMainPath = "trends";
    internal const string OverviewPath = "overview";

    public TrendsController(ILoggerFactory loggerFactory, IMediator mediator)
        : base(loggerFactory, mediator)
    {
    }

    [SwaggerOperation(Summary = "Price index, biggest movers, smaller packs, store chains and sales, added up over everyone's prices")]
    [HttpGet(OverviewPath)]
    public async Task<ActionResult<ResultModel<TrendsOverviewModel>>> GetOverview([FromQuery] TrendsQueryModel query)
        => Ok(await _mediator.Send(new GetOverviewTrendsQuery(query)));
}
