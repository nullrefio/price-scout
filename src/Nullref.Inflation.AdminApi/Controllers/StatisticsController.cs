using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Queries;
using Nullref.Inflation.AdminServices.Features.Statistics.Models;
using Nullref.Inflation.AdminServices.Features.Statistics.Queries;
using Swashbuckle.AspNetCore.Annotations;

namespace Nullref.Inflation.AdminApi.Controllers;

/// <summary>What the admin dashboard shows. <see cref="AppControllerBase"/> requires a signed-in caller, which in this host means the administrator.</summary>
[Route($"api/v{{version:apiVersion}}/{ControllerMainPath}")]
public class StatisticsController : AppControllerBase
{
    internal const string ControllerMainPath = "statistics";
    internal const string SummaryPath = "summary";
    internal const string ActivityPath = "activity";
    internal const string BreakdownPath = "breakdown";
    internal const string PipelinePath = "pipeline";
    internal const string CatalogPath = "catalog";
    internal const string AiPath = "ai";
    internal const string CapturesPath = "captures";
    internal const string SessionPath = "session";
    internal const string ProductPath = "product";
    internal const string PriceTrendPath = "product/{productId:guid}/price-trend";

    public StatisticsController(ILoggerFactory loggerFactory, IMediator mediator)
        : base(loggerFactory, mediator)
    {
    }

    [SwaggerOperation(Summary = "The headline counts, with their change against the previous period")]
    [HttpGet(SummaryPath)]
    public async Task<ActionResult<SummaryModel>> GetSummary([Required, FromQuery] StatisticsQueryModel query)
        => Ok(await _mediator.Send(new GetSummaryStatisticsQuery(query)));

    [SwaggerOperation(Summary = "Registrations, captures, products and price data points per day")]
    [HttpGet(ActivityPath)]
    public async Task<ActionResult<ActivityModel>> GetActivity([Required, FromQuery] StatisticsQueryModel query)
        => Ok(await _mediator.Send(new GetActivityStatisticsQuery(query)));

    [SwaggerOperation(Summary = "Price data points by place, currency and price type, and the busiest stores and contributors")]
    [HttpGet(BreakdownPath)]
    public async Task<ActionResult<BreakdownModel>> GetBreakdown([Required, FromQuery] StatisticsQueryModel query)
        => Ok(await _mediator.Send(new GetBreakdownStatisticsQuery(query)));

    [SwaggerOperation(Summary = "Health of the capture pipeline: statuses, the review queue and how captures were read")]
    [HttpGet(PipelinePath)]
    public async Task<ActionResult<PipelineModel>> GetPipeline([Required, FromQuery] StatisticsQueryModel query)
        => Ok(await _mediator.Send(new GetPipelineStatisticsQuery(query)));

    [SwaggerOperation(Summary = "Catalog size and data quality")]
    [HttpGet(CatalogPath)]
    public async Task<ActionResult<CatalogStatsModel>> GetCatalog()
        => Ok(await _mediator.Send(new GetCatalogStatisticsQuery()));

    [SwaggerOperation(Summary = "Label-reading model calls: tokens, reported cost, time and failures, by model and day")]
    [HttpGet(AiPath)]
    public async Task<ActionResult<AiUsageModel>> GetAi([Required, FromQuery] StatisticsQueryModel query)
        => Ok(await _mediator.Send(new GetAiStatisticsQuery(query)));

    [SwaggerOperation(Summary = "The latest 100 captures with photo sizes, what was found in them, and what reading them cost")]
    [HttpGet(CapturesPath)]
    public async Task<ActionResult<RecentCapturesModel>> GetRecentCaptures()
        => Ok(await _mediator.Send(new GetRecentCapturesStatisticsQuery()));

    [SwaggerOperation(Summary = "Scan sessions: how many, how long, how many scans each and where")]
    [HttpGet(SessionPath)]
    public async Task<ActionResult<SessionStatsModel>> GetSessions([Required, FromQuery] StatisticsQueryModel query)
        => Ok(await _mediator.Send(new GetSessionsStatisticsQuery(query)));

    [SwaggerOperation(Summary = "The products with the most price data points, optionally searched by name, brand or barcode")]
    [HttpGet(ProductPath)]
    public async Task<ActionResult<ListItemsModel<ProductActivityModel>>> GetProducts([Required, FromQuery] ProductSearchQueryModel query)
        => Ok(await _mediator.Send(new GetProductsStatisticsQuery(query)));

    [SwaggerOperation(Summary = "Monthly median regular unit prices of a product, per country and currency")]
    [HttpGet(PriceTrendPath)]
    public async Task<ActionResult<ListItemsModel<PriceTrendModel>>> GetPriceTrend([Required, FromRoute] Guid productId, [FromQuery] PriceTrendQueryModel query)
        => Ok(await _mediator.Send(new GetPriceTrendProductQuery(productId, query)));
}
