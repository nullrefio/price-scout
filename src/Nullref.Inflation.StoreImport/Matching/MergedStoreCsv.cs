using System.Globalization;

namespace Nullref.Inflation.StoreImport.Matching;

/// <summary>The merged stores as CSV, for checking a run by eye or in a spreadsheet (<c>--dump</c>).</summary>
public static class MergedStoreCsv
{
    public static IEnumerable<string> Lines(IEnumerable<MergedStore> stores)
    {
        yield return "source,source_id,name,chain,city,city_from_place,state,latitude,longitude,category,other_ids,other_names,address,postal_code";
        foreach (var store in stores)
        {
            var others = store.Members.Skip(1).ToList();
            yield return string.Join(',',
                store.Primary.Source,
                store.Primary.SourceId,
                Quote(store.Name),
                Quote(store.Chain),
                Quote(store.City),
                store.CityFromPlace ? "1" : "0",
                Quote(store.State),
                store.Latitude.ToString("0.000000", CultureInfo.InvariantCulture),
                store.Longitude.ToString("0.000000", CultureInfo.InvariantCulture),
                store.Primary.Category,
                Quote(string.Join(' ', others.Select(x => x.SourceId))),
                Quote(string.Join(" | ", others.Select(x => x.Name ?? x.Brand))),
                Quote(store.Address),
                Quote(store.PostalCode));
        }
    }

    private static string Quote(string? value) => value is null ? string.Empty : $"\"{value.Replace("\"", "\"\"")}\"";
}
