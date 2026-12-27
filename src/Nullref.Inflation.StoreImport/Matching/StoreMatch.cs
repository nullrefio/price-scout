namespace Nullref.Inflation.StoreImport.Matching;

/// <summary>The rule that decides two records stand for one store. Used to merge the sources and to find an existing store again.</summary>
public static class StoreMatch
{
    /// <summary>Two records whose names (or a name and a brand) match are one store when this close.</summary>
    public const double SameNameMetres = 75;

    /// <summary>Two records of the same chain are one store when this close, whatever their names.</summary>
    public const double SameChainMetres = 40;

    /// <summary>
    /// The distances when one record is an OpenStreetMap way or relation. Its position is the centre of a building outline, which for a hypermarket lies 80 to 150 m from where Overture puts the place.
    /// </summary>
    public const double AreaSameNameMetres = 150;

    public const double AreaSameChainMetres = 75;

    /// <param name="area">True when either record is an outline (an OpenStreetMap way or relation) rather than a point.</param>
    public static bool IsSameStore(string? nameA, string? chainA, string? nameB, string? chainB, double metres, bool area = false)
    {
        if (metres <= (area ? AreaSameNameMetres : SameNameMetres) && (NameKey.SameName(nameA, nameB) || NameKey.SameName(nameA, chainB) || NameKey.SameName(chainA, nameB)))
        {
            return true;
        }

        return metres <= (area ? AreaSameChainMetres : SameChainMetres)
            && !string.IsNullOrWhiteSpace(chainA)
            && !string.IsNullOrWhiteSpace(chainB)
            && NameKey.ChainKey(chainA) is { Length: > 0 } key
            && key == NameKey.ChainKey(chainB);
    }
}
