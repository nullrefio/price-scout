namespace Nullref.Inflation.Infrastructure;

/// <summary>Bound from the <c>DeepSeek</c> configuration section, for the label extractor when <see cref="LabelReadingSettings.Provider"/> is DeepSeek. Any service with the same request shape works, so <see cref="ChatCompletionsSettings.BaseUrl"/> may point elsewhere.</summary>
public class DeepSeekSettings() : ChatCompletionsSettings(SectionKey, DefaultModel, DefaultBaseUrl)
{
    public const string SectionKey = "DeepSeek";
    public const string DefaultModel = "deepseek-flash";
    public const string DefaultBaseUrl = "https://api.deepseek.com";
}
