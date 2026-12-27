namespace Nullref.Inflation.StoreImport.Tests;

public sealed class SourceFolderTests : IDisposable
{
    private readonly string _root = Path.Combine(Path.GetTempPath(), Path.GetRandomFileName());

    public void Dispose()
    {
        if (Directory.Exists(_root))
        {
            Directory.Delete(_root, true);
        }
    }

    private void Touch(params string[] parts)
    {
        var path = Path.Combine([_root, .. parts]);
        Directory.CreateDirectory(Path.GetDirectoryName(path)!);
        File.WriteAllText(path, string.Empty);
    }

    [Fact]
    public void OvertureRelease_TakesTheNewestFolder()
    {
        Touch("overture", "2026-11-18.0", "places", "a.parquet");
        Touch("overture", "2026-12-16.0", "places", "a.parquet");

        Assert.Equal("2026-12-16.0", new SourceFolder(_root).OvertureRelease(null));
    }

    [Fact]
    public void OpenStreetMapFiles_OneMissing_Throws()
    {
        Touch("osm", "geofabrik-US-WA.osm.pbf");

        var error = Assert.Throws<FileNotFoundException>(() => new SourceFolder(_root).OpenStreetMapFiles([new Subdivision("US-WA", "Washington"), new Subdivision("US-OR", "Oregon")]));

        Assert.Contains("US-OR", error.Message);
    }
}
