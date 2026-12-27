namespace Nullref.Inflation.Infrastructure;

/// <summary>Bound from the <c>Capture</c> configuration section: how a submitted capture is recorded.</summary>
public class CaptureSettings
{
    public const string SectionKey = "Capture";

    /// <summary>True records a capture that passes every rule at once. False, the default while testing, holds it until the contributor verifies it.</summary>
    public bool AutoAccept { get; set; }

    /// <summary>How many days the photo of a capture that went to review is kept on the server, for the admin dashboard to show, download and read again. Other photos go as soon as they are dealt with. 0 keeps none. Decided 2026-12-21.</summary>
    public int FailedPhotoDays { get; set; } = 30;

    /// <summary>The most price tags taken from one shelf photo. At most 50.</summary>
    public int ShelfMaxTags { get; set; } = 20;

    /// <summary>A shelf photo is scaled down to this long edge, in pixels, before it is read. 0, the default, keeps every pixel: tags are cut from the full-size photo (only the picture sent whole to the model is limited, see <c>ShelfImage.ModelEdge</c>).</summary>
    public int ShelfMaxImageEdge { get; set; }
}
