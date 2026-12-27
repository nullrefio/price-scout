using System.Diagnostics;
using System.Text.Json;
using Microsoft.Extensions.DependencyInjection;
using SkiaSharp;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

/// <summary>Whose photo the model calls made from here are about.</summary>
public sealed record AiCallSubject(Guid? ContributorId, Guid? CaptureId, Guid? ClientRequestId)
{
    private static readonly AsyncLocal<AiCallSubject?> s_current = new();

    public static AiCallSubject? Current => s_current.Value;

    /// <summary>Applies to the calling async method and everything it awaits.</summary>
    public static void Set(Guid? contributorId, Guid? captureId, Guid? clientRequestId) => s_current.Value = new(contributorId, captureId, clientRequestId);
}

public interface IAiCallLog
{
    /// <summary>Saves one call. Never throws: a photo is read whether or not its cost can be written down.</summary>
    Task Record(DbEntity.AiCall call);
}

/// <summary>Saves through a context of its own: several tags are read at once, and a failed capture must not lose the record of what it cost.</summary>
[SingletonLifetime]
public class AiCallLog : IAiCallLog
{
    private readonly IServiceScopeFactory _scopes;
    private readonly ILogger<AiCallLog> _logger;

    public AiCallLog(IServiceScopeFactory scopes, ILogger<AiCallLog> logger)
    {
        _scopes = scopes.ThrowIfArgumentNull();
        _logger = logger.ThrowIfArgumentNull();
    }

    public async Task Record(DbEntity.AiCall call)
    {
        try
        {
            await using var scope = _scopes.CreateAsyncScope();
            var context = scope.ServiceProvider.GetRequiredService<DataStorage.DataContext>();
            call.StartedAt = scope.ServiceProvider.GetRequiredService<IDateService>().CurrentDate.AddMilliseconds(-call.DurationMs);
            context.AiCall.Add(call);
            await context.SaveChangesAsync(CancellationToken.None);
        }
        catch (Exception exception)
        {
            _logger.LogError(exception, "A model call could not be saved: {Provider} {Model}, {DurationMs} ms, {InputTokens} in, {OutputTokens} out, {CostUsd} USD", call.Provider, call.Model, call.DurationMs, call.InputTokens, call.OutputTokens, call.CostUsd);
        }
    }
}

/// <summary>Times one call and gathers what is known about it.</summary>
public sealed class AiCallTimer
{
    private readonly Stopwatch _watch = Stopwatch.StartNew();

    public AiCallTimer(AiCallOperationConstants operation, string provider, string model, int maxTokens, byte[] jpeg)
    {
        var subject = AiCallSubject.Current;
        Call = new DbEntity.AiCall
        {
            Operation = operation,
            Outcome = AiCallOutcomeConstants.Failed,
            Provider = provider,
            Model = Fit(model, DbEntity.AiCall.MaxLengthValues.Model)!,
            MaxTokens = maxTokens,
            ImageBytes = jpeg.Length,
            ContributorId = subject?.ContributorId,
            CaptureId = subject?.CaptureId,
            ClientRequestId = subject?.ClientRequestId,
        };

        // Reads the header only.
        using var data = SKData.CreateCopy(jpeg);
        using var codec = SKCodec.Create(data);
        (Call.ImageWidth, Call.ImageHeight) = (codec?.Info.Width, codec?.Info.Height);
    }

    public DbEntity.AiCall Call { get; }

    /// <summary>Call when the answer has arrived, so that reading it is not counted.</summary>
    public void Stop() => _watch.Stop();

    public Task Save(IAiCallLog? log)
    {
        _watch.Stop();
        Call.DurationMs = (int)Math.Min(_watch.ElapsedMilliseconds, int.MaxValue);
        return log?.Record(Call) ?? Task.CompletedTask;
    }

    public static string? Fit(string? value, int length) => value is null || value.Length <= length ? value : value[..length];

    /// <summary>What an OpenAI-style answer says about itself. A field that is missing or of another type is left empty.</summary>
    public void ReadChatCompletion(JsonElement root)
    {
        if (Text(root, "model") is { } model)
        {
            Call.Model = Fit(model, DbEntity.AiCall.MaxLengthValues.Model)!;
        }

        Call.ResponseId = Fit(Text(root, "id"), DbEntity.AiCall.MaxLengthValues.ResponseId);
        Call.UpstreamProvider = Fit(Text(root, "provider"), DbEntity.AiCall.MaxLengthValues.Provider);
        if (Child(root, "usage") is not { ValueKind: JsonValueKind.Object } usage)
        {
            return;
        }

        Call.RawUsage = Fit(usage.GetRawText(), DbEntity.AiCall.MaxLengthValues.RawUsage);
        Call.InputTokens = Number(usage, "prompt_tokens");
        Call.OutputTokens = Number(usage, "completion_tokens");
        Call.ReasoningTokens = Number(Child(usage, "completion_tokens_details"), "reasoning_tokens");
        // OpenRouter and DeepSeek name the cached counts differently.
        Call.CacheReadTokens = Number(Child(usage, "prompt_tokens_details"), "cached_tokens") ?? Number(usage, "prompt_cache_hit_tokens");
        Call.CacheWriteTokens = Number(Child(usage, "prompt_tokens_details"), "cache_write_tokens");
        Call.CostUsd = Child(usage, "cost") is { ValueKind: JsonValueKind.Number } cost && cost.TryGetDecimal(out var dollars) ? dollars : null;
    }

    private static JsonElement? Child(JsonElement? parent, string name)
        => parent is { ValueKind: JsonValueKind.Object } value && value.TryGetProperty(name, out var child) ? child : null;

    private static string? Text(JsonElement? parent, string name)
        => Child(parent, name) is { ValueKind: JsonValueKind.String } value ? value.GetString() : null;

    private static int? Number(JsonElement? parent, string name)
        => Child(parent, name) is { ValueKind: JsonValueKind.Number } value && value.TryGetInt32(out var number) ? number : null;
}
