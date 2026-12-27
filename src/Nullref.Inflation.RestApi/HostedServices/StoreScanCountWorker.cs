using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Services;

namespace Nullref.Inflation.RestApi.HostedServices;

/// <summary>Counts each store's scans when the API starts and then once a day.</summary>
public sealed class StoreScanCountWorker : BackgroundService
{
    private static readonly TimeSpan Interval = TimeSpan.FromDays(1);

    private readonly IServiceScopeFactory _scopeFactory;
    private readonly ILogger<StoreScanCountWorker> _logger;

    public StoreScanCountWorker(IServiceScopeFactory scopeFactory, ILogger<StoreScanCountWorker> logger)
    {
        _scopeFactory = scopeFactory.ThrowIfArgumentNull();
        _logger = logger.ThrowIfArgumentNull();
    }

    protected override async Task ExecuteAsync(CancellationToken stoppingToken)
    {
        using var timer = new PeriodicTimer(Interval);
        try
        {
            do
            {
                await RunOnce(stoppingToken);
            }
            while (await timer.WaitForNextTickAsync(stoppingToken));
        }
        catch (OperationCanceledException) when (stoppingToken.IsCancellationRequested)
        {
        }
    }

    private async Task RunOnce(CancellationToken stoppingToken)
    {
        try
        {
            using var scope = _scopeFactory.CreateScope();
            var changed = await scope.ServiceProvider.GetRequiredService<IStoreScanCountService>().Refresh(stoppingToken);
            _logger.LogInformation("Store scan counts updated for {StoreCount} stores", changed);
        }
        catch (Exception exception) when (!stoppingToken.IsCancellationRequested)
        {
            _logger.LogError(exception, "Could not count the scans per store");
        }
    }
}
