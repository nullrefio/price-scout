namespace Nullref.Inflation.DataStorage.Services.Core.Features.Compatibility;

/// <summary>
/// Whether an app can still talk to this API. Read <c>docs/api-compatibility.md</c> before changing <see cref="Level"/>.
/// </summary>
public static class ApiCompatibility
{
    /// <summary>
    /// The level of the API this server speaks. Raise it, together with the app's <c>lib/api_compat.dart</c>, only for a change that an app already installed cannot cope with. A new build or an added field is not such a change.
    /// </summary>
    public const int Level = 1;

    /// <summary>The request header in which the app says its level.</summary>
    public const string LevelHeader = "X-App-Api-Level";

    public const string UpdateRequiredCode = "app_update_required";

    public static class Keys
    {
        public const string MinAppApiLevel = "MinAppApiLevel";
        public const string RecommendedAppApiLevel = "RecommendedAppApiLevel";
        public const string UpdateMessage = "UpdateMessage";
        public const string DownloadUrl = "DownloadUrl";
    }
}
