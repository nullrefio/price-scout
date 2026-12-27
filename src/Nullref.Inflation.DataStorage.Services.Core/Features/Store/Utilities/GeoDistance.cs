namespace Nullref.Inflation.DataStorage.Services.Core.Features.Store.Utilities;

/// <summary>A bounding box the database can filter on, and the great-circle distance that refines what comes back.</summary>
public static class GeoDistance
{
    /// <summary>The scale the coordinate columns keep.</summary>
    public const int CoordinateDecimals = 4;

    private const double EarthRadiusMetres = 6_371_000d;
    private const double MetresPerDegree = EarthRadiusMetres * Math.PI / 180d;
    private const double StoredCoordinateEpsilon = 0.0001d;

    /// <summary>
    /// The latitudes and longitudes that contain every point within <paramref name="radiusMetres"/>. When the box crosses the antimeridian <c>MinLongitude</c> is greater than <c>MaxLongitude</c>, and a point matches either side.
    /// </summary>
    public static (double MinLatitude, double MaxLatitude, double MinLongitude, double MaxLongitude) BoundingBox(double latitude, double longitude, double radiusMetres)
    {
        var latitudeDelta = (radiusMetres / MetresPerDegree) + StoredCoordinateEpsilon;
        var cosine = Math.Max(Math.Cos(ToRadians(latitude)), 0.01d);
        var longitudeDelta = (radiusMetres / (MetresPerDegree * cosine)) + StoredCoordinateEpsilon;

        var minLongitude = longitude - longitudeDelta;
        var maxLongitude = longitude + longitudeDelta;
        if (minLongitude < -180)
        {
            minLongitude += 360;
        }

        if (maxLongitude > 180)
        {
            maxLongitude -= 360;
        }

        return (latitude - latitudeDelta, latitude + latitudeDelta, minLongitude, maxLongitude);
    }

    public static double Metres(double fromLatitude, double fromLongitude, double toLatitude, double toLongitude)
    {
        var latitudeDelta = ToRadians(toLatitude - fromLatitude);
        var longitudeDelta = ToRadians(toLongitude - fromLongitude);
        var a = (Math.Sin(latitudeDelta / 2) * Math.Sin(latitudeDelta / 2))
            + (Math.Cos(ToRadians(fromLatitude)) * Math.Cos(ToRadians(toLatitude)) * Math.Sin(longitudeDelta / 2) * Math.Sin(longitudeDelta / 2));
        return EarthRadiusMetres * 2 * Math.Atan2(Math.Sqrt(a), Math.Sqrt(1 - a));
    }

    private static double ToRadians(double degrees) => degrees * Math.PI / 180d;
}
