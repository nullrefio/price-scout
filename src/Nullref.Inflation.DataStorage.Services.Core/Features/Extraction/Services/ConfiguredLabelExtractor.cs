namespace Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;

/// <summary>
/// Reads labels with the provider named by <see cref="LabelReadingSettings.Provider"/>. The provider settings are optional so that a host that never reads labels need only supply <see cref="AnthropicSettings"/>.
/// </summary>
[SingletonLifetime]
public class ConfiguredLabelExtractor : ILabelExtractor
{
    private readonly ILabelExtractor _inner;
    private readonly string _missing;

    public ConfiguredLabelExtractor(AnthropicSettings anthropic, ILoggerFactory loggers, LabelReadingSettings? reading = null, DeepSeekSettings? deepSeek = null, OpenRouterSettings? openRouter = null, IAiCallLog? calls = null)
    {
        reading ??= new LabelReadingSettings();
        deepSeek ??= new DeepSeekSettings();
        openRouter ??= new OpenRouterSettings();
        _inner = Create(reading, anthropic, deepSeek, openRouter, loggers, calls);
        _missing = Missing(reading, anthropic, deepSeek, openRouter);
    }

    /// <summary>What to set when the chosen provider has no key, naming another provider that does have one.</summary>
    private static string Missing(LabelReadingSettings reading, AnthropicSettings anthropic, DeepSeekSettings deepSeek, OpenRouterSettings openRouter)
    {
        (string Provider, bool HasKey)[] providers =
        [
            (LabelReadingSettings.Anthropic, anthropic.IsConfigured),
            (LabelReadingSettings.DeepSeek, deepSeek.IsConfigured),
            (LabelReadingSettings.OpenRouter, openRouter.IsConfigured),
        ];
        var chosen = providers.First(x => x.Provider.Equals(reading.Provider.Trim(), StringComparison.OrdinalIgnoreCase)).Provider;
        var other = providers.FirstOrDefault(x => x.HasKey && x.Provider != chosen).Provider;
        var message = $"LabelReading:Provider is {chosen} and {chosen}:ApiKey is empty";
        return other is null ? message : $"{message}; {other}:ApiKey is set, so set LabelReading:Provider to {other}";
    }

    public static ILabelExtractor Create(LabelReadingSettings reading, AnthropicSettings anthropic, DeepSeekSettings deepSeek, OpenRouterSettings openRouter, ILoggerFactory loggers, IAiCallLog? calls = null)
    {
        var provider = reading.Provider?.Trim() ?? string.Empty;
        if (provider.Equals(LabelReadingSettings.Anthropic, StringComparison.OrdinalIgnoreCase))
        {
            return new ClaudeLabelExtractor(anthropic, loggers.CreateLogger<ClaudeLabelExtractor>(), calls);
        }

        if (provider.Equals(LabelReadingSettings.DeepSeek, StringComparison.OrdinalIgnoreCase))
        {
            return new ChatCompletionsLabelExtractor(deepSeek, loggers.CreateLogger<ChatCompletionsLabelExtractor>(), calls);
        }

        if (provider.Equals(LabelReadingSettings.OpenRouter, StringComparison.OrdinalIgnoreCase))
        {
            return new ChatCompletionsLabelExtractor(openRouter, loggers.CreateLogger<ChatCompletionsLabelExtractor>(), calls);
        }

        throw new InvalidOperationException($"LabelReading:Provider must be {LabelReadingSettings.Anthropic}, {LabelReadingSettings.DeepSeek} or {LabelReadingSettings.OpenRouter}, not '{reading.Provider}'.");
    }

    public async Task<ShelfExtractionResult> ExtractShelf(byte[] jpeg, int maxTags, CancellationToken cancellationToken = default)
    {
        var result = await _inner.ExtractShelf(jpeg, maxTags, cancellationToken);
        return result.Status == LabelExtractionStatus.NotConfigured ? result with { Detail = _missing } : result;
    }

    public Task<IReadOnlyList<TagBox>> LocateTags(byte[] jpeg, int maxTags, CancellationToken cancellationToken = default)
        => _inner.LocateTags(jpeg, maxTags, cancellationToken);

    public async Task<LabelExtractionResult> Extract(byte[] jpeg, CancellationToken cancellationToken = default)
    {
        var result = await _inner.Extract(jpeg, cancellationToken);
        return result.Status == LabelExtractionStatus.NotConfigured ? result with { Detail = _missing } : result;
    }
}
