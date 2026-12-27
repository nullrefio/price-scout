using Nullref.Inflation.StoreImport.Sources;

namespace Nullref.Inflation.StoreImport.Matching;

/// <summary>
/// Gives a store a city, and a state, from the nearest OpenStreetMap settlement when neither source has one. No reverse geocoder is called.
/// "Nearest" is weighted by size, so a store in a city's outskirts takes the city rather than a hamlet a little closer: the distance is divided by 4 for a city, 2 for a town, 1 for a village and 0.5 for a hamlet.
/// </summary>
public sealed class CityResolver
{
    /// <summary>The search widens through these radii until something is found.</summary>
    private static readonly double[] s_searchMetres = [10_000, 30_000, 100_000, 300_000];

    private readonly SpatialGrid<PlaceNode> _grid = new(0.1d);

    public CityResolver(IEnumerable<PlaceNode> places)
    {
        foreach (var place in places)
        {
            _grid.Add(place.Latitude, place.Longitude, place);
        }
    }

    public int Count => _grid.Count;

    public static double Weight(string kind) => kind switch
    {
        "city" => 4d,
        "town" => 2d,
        "village" => 1d,
        _ => 0.5d,
    };

    /// <summary>The best settlement for a position, or null when there is none within the widest search.</summary>
    public PlaceNode? Nearest(double latitude, double longitude)
    {
        foreach (var radius in s_searchMetres)
        {
            var found = _grid.Near(latitude, longitude, radius);
            if (found.Count > 0)
            {
                return found.MinBy(x => x.Metres / Weight(x.Item.Kind)).Item;
            }
        }

        return null;
    }
}
