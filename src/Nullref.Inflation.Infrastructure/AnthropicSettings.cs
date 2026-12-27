namespace Nullref.Inflation.Infrastructure;

/// <summary>Bound from the <c>Anthropic</c> configuration section, for the label extractor. An empty <see cref="ApiKey"/> means the extractor is not configured.</summary>
public class AnthropicSettings
{
    public string ApiKey { get; set; } = string.Empty;
    public const string DefaultModel = "claude-opus-5-5";

    public string Model { get; set; } = DefaultModel;

    public bool IsConfigured => !string.IsNullOrWhiteSpace(ApiKey);
}
