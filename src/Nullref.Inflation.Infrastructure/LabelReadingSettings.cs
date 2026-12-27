namespace Nullref.Inflation.Infrastructure;

/// <summary>Bound from the <c>LabelReading</c> configuration section: which model reads shelf labels.</summary>
public class LabelReadingSettings
{
    public const string Anthropic = "Anthropic";
    public const string DeepSeek = "DeepSeek";
    public const string OpenRouter = "OpenRouter";

    /// <summary><see cref="Anthropic"/>, <see cref="DeepSeek"/> or <see cref="OpenRouter"/>, whichever case. Each has its own section holding its key; the OpenRouter section names the model.</summary>
    public string Provider { get; set; } = Anthropic;
}
