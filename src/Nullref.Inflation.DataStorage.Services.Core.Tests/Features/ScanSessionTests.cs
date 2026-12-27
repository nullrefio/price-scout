using Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.ScanSession.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class ScanSessionTests : TestBase
{
    private Guid _contributor;

    private async Task Scan(Guid storeId, int minute)
    {
        var context = NewContext();
        var capture = new DbEntity.Capture { ContributorId = _contributor, ClientCaptureId = Guid.NewGuid(), StoreId = storeId, ObservedAt = Dates.CurrentDate.AddMinutes(minute), Status = CaptureStatusConstants.Pending };
        await context.AssignScanSession(capture);
        context.Capture.Add(capture);
        await context.SaveChangesAsync();
    }

    /// <summary>Oldest first, as (first minute, last minute, scans).</summary>
    private async Task<List<(int, int, int)>> Sessions()
    {
        User.UserId = _contributor;
        var page = await new ScanSessionService(Configuration()).Get(new ScanSessionListQueryModel { PageNumber = 1, PageSize = 20 });
        var start = Dates.CurrentDate;
        return page.Items
            .Select(x => ((int)(x.StartedAt.ToDateTimeUnspecified() - start).TotalMinutes, (int)(x.EndedAt.ToDateTimeUnspecified() - start).TotalMinutes, x.ScanCount))
            .OrderBy(x => x.Item1)
            .ToList();
    }

    [Fact]
    public async Task ScansInOneStore_AreOneSession()
    {
        _contributor = await AddContributor();
        var store = await AddStore();

        await Scan(store, 0);
        await Scan(store, 4);
        await Scan(store, 60);

        Assert.Equal([(0, 60, 3)], await Sessions());
    }

    [Fact]
    public async Task ALongPause_StartsANewSession()
    {
        _contributor = await AddContributor();
        var store = await AddStore();

        await Scan(store, 0);
        await Scan(store, 61);

        Assert.Equal([(0, 0, 1), (61, 61, 1)], await Sessions());
    }

    [Fact]
    public async Task AnotherStore_EndsTheSession()
    {
        _contributor = await AddContributor();
        var first = await AddStore();
        var second = await AddStore(name: "TEST second");

        await Scan(first, 0);
        await Scan(second, 10);
        await Scan(first, 20);

        Assert.Equal([(0, 0, 1), (10, 10, 1), (20, 20, 1)], await Sessions());
    }

    [Fact]
    public async Task AnEarlierScanUploadedLate_JoinsTheSession()
    {
        _contributor = await AddContributor();
        var store = await AddStore();

        await Scan(store, 30);
        await Scan(store, 0);

        Assert.Equal([(0, 30, 2)], await Sessions());
    }

    [Fact]
    public async Task ALateScanBetweenTwoSessions_MergesThem()
    {
        _contributor = await AddContributor();
        var store = await AddStore();

        await Scan(store, 0);
        await Scan(store, 100);
        await Scan(store, 50);

        Assert.Equal([(0, 100, 3)], await Sessions());
    }
}
