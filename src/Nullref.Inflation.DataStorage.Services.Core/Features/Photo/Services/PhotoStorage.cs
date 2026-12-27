namespace Nullref.Inflation.DataStorage.Services.Core.Features.Photo.Services;

public interface IPhotoStorage
{
    /// <summary>Saves the photo of a capture and returns its path relative to the storage root.</summary>
    Task<string> Save(Guid captureId, DateTime receivedAt, byte[] data);

    /// <summary>The photo, or null when there is no file at that path.</summary>
    Task<byte[]?> Read(string path);

    /// <summary>Whether there is a file at that path.</summary>
    bool Exists(string path);

    void Delete(string path);

    /// <summary>Deletes every photo last written before <paramref name="cutoff"/> (UTC), except those in <paramref name="keep"/>, and returns their paths relative to the storage root.</summary>
    List<string> DeleteOlderThan(DateTime cutoff, IReadOnlySet<string>? keep = null);
}

/// <summary>Photos in a local folder. A file name is made only from the capture id and the date, never from anything the client sent.</summary>
[SingletonLifetime]
public class LocalPhotoStorage : IPhotoStorage
{
    private readonly string _root;

    public LocalPhotoStorage(PhotoStorageSettings settings)
    {
        _root = Path.GetFullPath(settings.ThrowIfArgumentNull().RootPath);
    }

    public async Task<string> Save(Guid captureId, DateTime receivedAt, byte[] data)
    {
        var path = $"{receivedAt:yyyy}/{receivedAt:MM}/{captureId:N}.jpg";
        var full = Resolve(path);
        Directory.CreateDirectory(Path.GetDirectoryName(full)!);
        await File.WriteAllBytesAsync(full, data);
        return path;
    }

    public async Task<byte[]?> Read(string path)
    {
        var full = Resolve(path);
        return File.Exists(full) ? await File.ReadAllBytesAsync(full) : null;
    }

    public bool Exists(string path) => File.Exists(Resolve(path));

    public void Delete(string path)
    {
        var full = Resolve(path);
        if (File.Exists(full))
        {
            File.Delete(full);
        }
    }

    public List<string> DeleteOlderThan(DateTime cutoff, IReadOnlySet<string>? keep = null)
    {
        var deleted = new List<string>();
        if (!Directory.Exists(_root))
        {
            return deleted;
        }

        foreach (var file in Directory.EnumerateFiles(_root, "*.jpg", SearchOption.AllDirectories))
        {
            if (File.GetLastWriteTimeUtc(file) >= cutoff)
            {
                continue;
            }

            var relative = Path.GetRelativePath(_root, file).Replace('\\', '/');
            if (keep is not null && keep.Contains(relative))
            {
                continue;
            }

            File.Delete(file);
            deleted.Add(relative);
        }

        return deleted;
    }

    private string Resolve(string path)
    {
        var full = Path.GetFullPath(Path.Combine(_root, path));
        return full.StartsWith(_root + Path.DirectorySeparatorChar, StringComparison.OrdinalIgnoreCase)
            ? full
            : throw new InvalidOperationException("The photo path is outside the storage folder.");
    }
}
