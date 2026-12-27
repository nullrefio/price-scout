namespace Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Utilities;

public static class ScanSessionAssignment
{
    /// <summary>The longest pause between two scans in one store before the second starts a new session.</summary>
    public static readonly TimeSpan IdleLimit = TimeSpan.FromMinutes(60);

    /// <summary>
    /// Puts a new, unsaved capture into the contributor's session for that store and time, or starts one. A session is consecutive captures in one store, so the capture just before and the one just after decide it. Both are looked at because a phone can upload captures out of order.
    /// </summary>
    public static async Task AssignScanSession(this DataContext context, DbEntity.Capture capture)
    {
        var at = capture.ObservedAt;
        var own = context.Capture.Include(x => x.ScanSession).Where(x => x.ContributorId == capture.ContributorId);
        var previous = await own.Where(x => x.ObservedAt <= at).OrderByDescending(x => x.ObservedAt).FirstOrDefaultAsync();
        var next = await own.Where(x => x.ObservedAt > at).OrderBy(x => x.ObservedAt).FirstOrDefaultAsync();

        var before = SessionOf(previous, capture.StoreId, at);
        var after = SessionOf(next, capture.StoreId, at);
        var session = before ?? after;
        if (session is null)
        {
            session = new DbEntity.ScanSession
            {
                ContributorId = capture.ContributorId,
                StoreId = capture.StoreId,
                StartedAt = at,
                EndedAt = at,
            };
            context.ScanSession.Add(session);
        }
        else if (before is not null && after is not null && before.Id != after.Id)
        {
            // This capture fills the pause that had kept them apart.
            foreach (var moved in await context.Capture.Where(x => x.ScanSessionId == after.Id).ToListAsync())
            {
                moved.ScanSession = before;
            }

            before.EndedAt = Latest(before.EndedAt, after.EndedAt);
            context.ScanSession.Remove(after);
        }

        session.StartedAt = session.StartedAt < at ? session.StartedAt : at;
        session.EndedAt = Latest(session.EndedAt, at);
        capture.ScanSession = session;
    }

    private static DbEntity.ScanSession? SessionOf(DbEntity.Capture? neighbour, Guid storeId, DateTime at)
        => neighbour is not null && neighbour.StoreId == storeId && (at - neighbour.ObservedAt).Duration() <= IdleLimit ? neighbour.ScanSession : null;

    private static DateTime Latest(DateTime first, DateTime second) => first > second ? first : second;
}
