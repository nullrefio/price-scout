using Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Services;

namespace Nullref.Inflation.RestApi.HostedServices;

/// <summary>Clears the internet address kept with each device once it is older than the retention period: when the API starts and then every hour.</summary>
public sealed class RegistrationAddressWorker : BackgroundService
{
    private static readonly TimeSpan Interval = TimeSpan.FromHours(1);

    private readonly IServiceScopeFactory _scopeFactory;
    private readonly ILogger<RegistrationAddressWorker> _logger;

    public RegistrationAddressWorker(IServiceScopeFactory scopeFactory, ILogger<RegistrationAddressWorker> logger)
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
            var cleared = await scope.ServiceProvider.GetRequiredService<IRegistrationAddressCleaner>().Clear(stoppingToken);
            if (cleared > 0)
            {
                _logger.LogInformation("Cleared the registration address of {DeviceCount} devices", cleared);
            }
        }
        catch (Exception exception) when (!stoppingToken.IsCancellationRequested)
        {
            _logger.LogError(exception, "Could not clear old registration addresses");
        }
    }
}
