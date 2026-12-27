namespace Nullref.Inflation.StoreImport.Sources;

/// <summary>
/// The one list of what counts as a grocery store, in each source's own vocabulary. A place outside it is not imported.
/// </summary>
public static class GroceryCategories
{
    /// <summary>OpenStreetMap <c>shop</c> values. A fuel station counts only when it carries one of these as its <c>shop</c> tag.</summary>
    public static readonly IReadOnlySet<string> OpenStreetMapShops = new HashSet<string>(StringComparer.Ordinal)
    {
        "supermarket",
        "convenience",
        "grocery",
        "greengrocer",
        "wholesale",
        "department_store",
        "variety_store",
        "general",
    };

    /// <summary>
    /// Overture <c>taxonomy.primary</c> values (release 2026-11-18.0). A place counts when its primary category is one of these or sits below <c>grocery_store</c> in <c>taxonomy.hierarchy</c> (organic, international, mexican and other grocery stores).
    /// <c>warehouse_club_store</c> is left out: in this release it is mostly trade suppliers (electrical, plumbing, packaging), and the warehouse clubs themselves are also filed as <c>wholesale_grocer</c> or <c>superstore</c>.
    /// <c>specialty_foods_store</c> is left out: it is mostly delis and speciality shops, like OSM's <c>shop=deli</c>.
    /// </summary>
    public static readonly IReadOnlySet<string> OverturePrimary = new HashSet<string>(StringComparer.Ordinal)
    {
        "grocery_store",
        "convenience_store",
        "superstore",
        "discount_store",
        "department_store",
        "wholesale_grocer",
        "produce_store",
    };

    /// <summary>The Overture category whose descendants all count.</summary>
    public const string OvertureGroceryParent = "grocery_store";

    /// <summary>Overture fuel categories. They count only when one of <c>taxonomy.alternates</c> is in <see cref="OverturePrimary"/>.</summary>
    public static readonly IReadOnlySet<string> OvertureFuel = new HashSet<string>(StringComparer.Ordinal)
    {
        "gas_station",
        "fueling_station",
    };

    public static bool IsGroceryShop(string? shop) => shop is not null && OpenStreetMapShops.Contains(shop);

    /// <summary>The category to record for an Overture place, or null when the place does not count.</summary>
    public static string? OvertureCategory(string? primary, IReadOnlyCollection<string>? hierarchy, IReadOnlyCollection<string>? alternates)
    {
        if (primary is null)
        {
            return null;
        }

        if (OverturePrimary.Contains(primary) || (hierarchy is not null && hierarchy.Contains(OvertureGroceryParent)))
        {
            return primary;
        }

        if (OvertureFuel.Contains(primary) && alternates is not null && alternates.Any(OverturePrimary.Contains))
        {
            return primary;
        }

        return null;
    }
}
