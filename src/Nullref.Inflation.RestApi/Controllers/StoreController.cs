using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Commands;
using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Queries;
using Swashbuckle.AspNetCore.Annotations;

namespace Nullref.Inflation.RestApi.Controllers;

[Route($"api/v{{version:apiVersion}}/{ControllerMainPath}")]
public class StoreController : AppControllerBase
{
    internal const string ControllerMainPath = "store";
    internal const string NearbyPath = "nearby";

    public StoreController(ILoggerFactory loggerFactory, IMediator mediator)
        : base(loggerFactory, mediator)
    {
    }

    [SwaggerOperation(Summary = "Lists the stores within 100 metres of a position, nearest first")]
    [HttpPost(NearbyPath)]
    public async Task<ActionResult<ListItemsModel<NearbyStoreModel>>> CreateNearbySearch([Required, FromBody] NearbyStoreQueryModel query)
        => Created(await _mediator.Send(new GetNearbyStoreQuery(query)));

    [SwaggerOperation(Summary = "Adds a store; a store with the same name within 75 metres is returned instead")]
    [HttpPost]
    public async Task<ActionResult<StoreModel>> CreateStore([Required, FromBody] StoreCreateModel model)
        => Created(await _mediator.Send(new CreateStoreCommand(model)));
}
