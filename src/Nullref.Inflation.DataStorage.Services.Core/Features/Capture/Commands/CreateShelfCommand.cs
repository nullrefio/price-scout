using MediatR;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Commands;

// Written by hand: the generator makes commands for one service per feature, and ICaptureService is that one.
public record CreateShelfCommand(ShelfCreateModel Model, byte[] Photo) : IRequest<ShelfResultModel>;

public class CreateShelfCommandHandler : IRequestHandler<CreateShelfCommand, ShelfResultModel>
{
    private readonly IShelfCaptureService _service;

    public CreateShelfCommandHandler(IShelfCaptureService service) => _service = service;

    public Task<ShelfResultModel> Handle(CreateShelfCommand request, CancellationToken cancellationToken) => _service.CreateShelf(request.Model, request.Photo);
}
