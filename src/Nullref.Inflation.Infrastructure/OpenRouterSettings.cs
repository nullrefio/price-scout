namespace Nullref.Inflation.Infrastructure;

/// <summary>
/// Bound from the <c>OpenRouter</c> configuration section, for the label extractor when <see cref="LabelReadingSettings.Provider"/> is OpenRouter.
/// One section serves every OpenRouter model: change <see cref="ChatCompletionsSettings.Model"/> to switch, for example to another model id from openrouter.ai/models that accepts images.
/// </summary>
public class OpenRouterSettings() : ChatCompletionsSettings(SectionKey, DefaultModel, DefaultBaseUrl)
{
    public const string SectionKey = "OpenRouter";
    public const string DefaultModel = "qwen/qwen4-35b-a3b";
    public const string DefaultBaseUrl = "https://openrouter.ai/api/v1";
    public const string DefaultReasoningEffort = "none";

    /// <summary>
    /// Sent as OpenRouter's <c>reasoning.effort</c> (for example none, low, high). Reasoning counts against the answer's token limit, so the default turns it off; empty leaves the model's own default.
    /// </summary>
    public string ReasoningEffort { get; set; } = DefaultReasoningEffort;
}
