using Nullref.Inflation.DataStorage.Services.Core.Features.Store.Utilities;

namespace Nullref.Inflation.StoreImport.Matching;

/// <summary>An in-memory grid of points for "what is within this radius" lookups. Pick a cell size near the radius usually asked for: 0.001 degrees (about 111 m of latitude) for store matching.</summary>
public sealed class SpatialGrid<T>
{
    private const double MetresPerDegreeOfLatitude = 111_195d;

    private readonly double _cellDegrees;
    private readonly long _longitudeCells;
    private readonly Dictionary<(long Row, long Column), List<(double Latitude, double Longitude, T Item)>> _cells = [];

    public SpatialGrid(double cellDegrees = 0.001d)
    {
        _cellDegrees = cellDegrees;
        _longitudeCells = (long)Math.Round(360d / cellDegrees);
    }

    public int Count { get; private set; }

    public void Add(double latitude, double longitude, T item)
    {
        var key = (Row(latitude), Column(longitude));
        if (!_cells.TryGetValue(key, out var list))
        {
            list = [];
            _cells[key] = list;
        }

        list.Add((latitude, longitude, item));
        Count++;
    }

    /// <summary>Every item within <paramref name="radiusMetres"/>, nearest first.</summary>
    public List<(T Item, double Metres)> Near(double latitude, double longitude, double radiusMetres)
    {
        var cellMetres = MetresPerDegreeOfLatitude * _cellDegrees;
        var rows = (long)Math.Ceiling(radiusMetres / cellMetres);
        var cosine = Math.Max(Math.Cos(latitude * Math.PI / 180d), 0.01d);
        var columns = Math.Min((long)Math.Ceiling(radiusMetres / (cellMetres * cosine)), _longitudeCells / 2);
        var row = Row(latitude);
        var column = Column(longitude);

        var found = new List<(T Item, double Metres)>();
        for (var r = row - rows; r <= row + rows; r++)
        {
            for (var c = column - columns; c <= column + columns; c++)
            {
                if (!_cells.TryGetValue((r, ((c % _longitudeCells) + _longitudeCells) % _longitudeCells), out var list))
                {
                    continue;
                }

                foreach (var (itemLatitude, itemLongitude, item) in list)
                {
                    var metres = GeoDistance.Metres(latitude, longitude, itemLatitude, itemLongitude);
                    if (metres <= radiusMetres)
                    {
                        found.Add((item, metres));
                    }
                }
            }
        }

        found.Sort((a, b) => a.Metres.CompareTo(b.Metres));
        return found;
    }

    private long Row(double latitude) => (long)Math.Floor(latitude / _cellDegrees);

    private long Column(double longitude) => (((long)Math.Floor((longitude + 180d) / _cellDegrees) % _longitudeCells) + _longitudeCells) % _longitudeCells;
}
