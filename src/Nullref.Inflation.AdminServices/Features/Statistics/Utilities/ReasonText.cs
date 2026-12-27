using System.Text.RegularExpressions;

namespace Nullref.Inflation.AdminServices.Features.Statistics.Utilities;

/// <summary>Takes the numbers out of a review reason, so that "Price divided by size is 5.75" and "... is 6.10" count as one reason.</summary>
public static partial class ReasonText
{
    public static string Generalize(string reason) => Number().Replace(reason, "…");

    [GeneratedRegex(@"\d+(\.\d+)?")]
    private static partial Regex Number();
}
