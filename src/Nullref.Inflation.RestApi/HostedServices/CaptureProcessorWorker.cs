using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;

namespace Nullref.Inflation.RestApi.HostedServices;

public class CaptureProcessingSettings
{
    public bool Enabled { get; set; } = true;
    public int IntervalSeconds { get; set; } = 2;

    /// <summary>How many captures are processed at the same time. Each reading waits mostly on the label reader, so more than one at once is nearly free; 1 restores the old one-by-one order. Maintainer, 2026-12-21: "I see no reason to do everything serially".</summary>
    public int MaxParallel { get; set; } = 3;

    /// <summary>How often photos older than an hour are purged.</summary>
    public int PurgeIntervalMinutes { get; set; } = 60;
}

/// <summary>Takes pending captures through the pipeline, each in its own scope. The API is assumed to run as one instance.</summary>
public sealed class CaptureProcessorWorker : BackgroundService
{
    private readonly IServiceScopeFactory _scopeFactory;
    private readonly ILogger<CaptureProcessorWorker> _logger;
    private readonly TimeSpan _interval;
    private readonly TimeSpan _purgeInterval;
    private readonly int _maxParallel;
    private DateTime _lastPurge = DateTime.MinValue;

    public CaptureProcessorWorker(IServiceScopeFactory scopeFactory, ILogger<CaptureProcessorWorker> logger, CaptureProcessingSettings settings)
    {
        _scopeFactory = scopeFactory.ThrowIfArgumentNull();
        _logger = logger.ThrowIfArgumentNull();
        _interval = TimeSpan.FromSeconds(Math.Max(1, settings.ThrowIfArgumentNull().IntervalSeconds));
        _purgeInterval = TimeSpan.FromMinutes(Math.Max(1, settings.PurgeIntervalMinutes));
        _maxParallel = Math.Clamp(settings.MaxParallel, 1, 8);
    }

    protected override async Task ExecuteAsync(CancellationToken stoppingToken)
    {
        using var timer = new PeriodicTimer(_interval);
        try
        {
            while (await timer.WaitForNextTickAsync(stoppingToken))
            {
                await RunOnce(stoppingToken);
                await PurgeIfDue(stoppingToken);
            }
        }
        catch (OperationCanceledException) when (stoppingToken.IsCancellationRequested)
        {
        }
    }

    /// <summary>Runs the photo purge when one is due, which is also right after the API starts, so photos left by a crash do not wait an hour.</summary>
    internal async Task PurgeIfDue(CancellationToken stoppingToken)
    {
        if (DateTime.UtcNow - _lastPurge < _purgeInterval)
        {
            return;
        }

        _lastPurge = DateTime.UtcNow;
        try
        {
            using var scope = _scopeFactory.CreateScope();
            await scope.ServiceProvider.GetRequiredService<ICaptureProcessorService>().PurgeOldPhotos(stoppingToken);
        }
        catch (Exception exception) when (!stoppingToken.IsCancellationRequested)
        {
            _logger.LogError(exception, "Could not purge old photos");
        }
    }

    /// <summary>One pass over the captures that are due. A failure is logged and never stops the worker; the capture's attempt count limits how often it is tried.</summary>
    internal async Task RunOnce(CancellationToken stoppingToken)
    {
        List<Guid> due;
        try
        {
            using var scope = _scopeFactory.CreateScope();
            due = await scope.ServiceProvider.GetRequiredService<ICaptureProcessorService>().GetDue();
        }
        catch (Exception exception) when (!stoppingToken.IsCancellationRequested)
        {
            _logger.LogError(exception, "Could not read the pending captures");
            return;
        }

        // Each capture has its own scope and database context, so they do not share state. Two captures of one new product at once can meet on the product's unique barcode: the loser fails, counts an attempt and is tried again after the retry delay.
        await Parallel.ForEachAsync(due, new ParallelOptions { MaxDegreeOfParallelism = _maxParallel, CancellationToken = stoppingToken }, async (captureId, cancellationToken) =>
        {
            try
            {
                using var scope = _scopeFactory.CreateScope();
                await scope.ServiceProvider.GetRequiredService<ICaptureProcessorService>().Process(captureId, cancellationToken);
            }
            catch (Exception exception) when (!stoppingToken.IsCancellationRequested)
            {
                _logger.LogError(exception, "Processing capture {CaptureId} failed", captureId);
            }
        });
    }
}
