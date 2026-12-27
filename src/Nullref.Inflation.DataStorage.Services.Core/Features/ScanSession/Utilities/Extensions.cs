using Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Models;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Utilities;

public static class Extensions
{
    public static ScanSessionModel ToModel(this DbEntity.ScanSession item) => new()
    {
        ScanSessionId = item.Id,
        StoreId = item.StoreId,
        StoreName = item.Store.Name,
        StartedAt = item.StartedAt.ToLocalDateTime(),
        EndedAt = item.EndedAt.ToLocalDateTime(),
        ScanCount = item.CaptureList.Count,
    };
}
