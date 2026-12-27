namespace Nullref.Inflation.DataStorage.Services.Core.Features.Compatibility.Models;

public class CompatibilityModel
{
    /// <summary>An app below this can no longer be used.</summary>
    public int MinLevel { get; internal set; }

    /// <summary>An app below this is offered an update.</summary>
    public int? RecommendedLevel { get; internal set; }

    public int ServerLevel { get; internal set; }

    public string? Message { get; internal set; }

    /// <summary>Where to get the app, when it is not the server's own download page.</summary>
    public string? DownloadUrl { get; internal set; }
}
