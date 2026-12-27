using Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Services;

public interface IScanSessionService
{
    [QueryMethod]
    Task<PaginatedResponseModel<ScanSessionModel>> Get(ScanSessionListQueryModel query);
}

[ScopedLifetime]
public class ScanSessionService : ServiceBase, IScanSessionService
{
    public ScanSessionService(IServiceConfiguration serviceConfiguration)
        : base(serviceConfiguration)
    {
    }

    public async Task<PaginatedResponseModel<ScanSessionModel>> Get(ScanSessionListQueryModel query)
    {
        query.Validate();
        var contributorId = await GetCallerContributorId();

        return await _context.ScanSession.AsNoTracking()
            .Include(x => x.Store)
            .Include(x => x.CaptureList)
            .Where(x => x.ContributorId == contributorId)
            .Mapper(query, x => x.ToModel())
            .ApplySort()
            .ToPagedModel();
    }
}
