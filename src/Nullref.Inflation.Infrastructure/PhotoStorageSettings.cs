namespace Nullref.Inflation.Infrastructure;

/// <summary>Bound from the <c>PhotoStorage</c> configuration section.</summary>
public class PhotoStorageSettings
{
    /// <summary>The local folder submitted photos are saved under.</summary>
    public string RootPath { get; set; } = "photo-storage";
}
