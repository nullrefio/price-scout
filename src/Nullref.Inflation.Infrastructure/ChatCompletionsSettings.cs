namespace Nullref.Inflation.Infrastructure;

/// <summary>
/// Settings for a label reader reached through an OpenAI-style chat-completions API. Each provider has its own configuration section and subclass; an empty <see cref="ApiKey"/> means the reader is not configured.
/// </summary>
public abstract class ChatCompletionsSettings
{
    private readonly string _defaultModel;
    private readonly string _defaultBaseUrl;

    protected ChatCompletionsSettings(string sectionName, string defaultModel, string defaultBaseUrl)
    {
        SectionName = sectionName;
        _defaultModel = defaultModel;
        _defaultBaseUrl = defaultBaseUrl;
        Model = defaultModel;
        BaseUrl = defaultBaseUrl;
    }

    /// <summary>The configuration section, named in error messages.</summary>
    public string SectionName { get; }

    public string ApiKey { get; set; } = string.Empty;

    /// <summary>A model that accepts images.</summary>
    public string Model { get; set; }

    /// <summary>Where chat completions are sent (<c>{BaseUrl}/chat/completions</c>). Must be https.</summary>
    public string BaseUrl { get; set; }

    public string ModelOrDefault => string.IsNullOrWhiteSpace(Model) ? _defaultModel : Model.Trim();

    public string BaseUrlOrDefault => string.IsNullOrWhiteSpace(BaseUrl) ? _defaultBaseUrl : BaseUrl.Trim();

    public bool IsConfigured => !string.IsNullOrWhiteSpace(ApiKey);
}
