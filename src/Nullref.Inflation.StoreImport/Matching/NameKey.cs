using System.Globalization;
using System.Text;

namespace Nullref.Inflation.StoreImport.Matching;

/// <summary>
/// The normalised forms names are compared in. Case, accents and punctuation never matter; store numbers and generic words ("Supercenter", "Market", "Store") do not matter for a store name; legal forms ("AS", "Inc") do not matter for a chain.
/// </summary>
public static class NameKey
{
    /// <summary>Words that say what kind of shop it is or what legal form its owner has, not which shop it is.</summary>
    private static readonly HashSet<string> s_genericWords = new(StringComparer.Ordinal)
    {
        "the", "and", "of",
        "supercenter", "superstore", "store", "stores", "shop", "shoppe", "market", "markets", "supermarket", "supermarkets", "neighborhood", "grocery", "groceries", "food", "foods", "mart",
        "kauplus", "pood", "toidupood", "kauplused", "toidukaubad", "toidukauplus",
        "veikals", "partikas", "produkti",
        "inc", "llc", "co", "corp", "corporation", "company", "ltd", "as", "ou", "eesti",
    };

    /// <summary>Words dropped from a chain after its first word: legal forms, and "Eesti" (Estonia), which names the national company rather than the chain ("Coop Eesti", "Rimi Eesti").</summary>
    private static readonly HashSet<string> s_chainSuffixes = new(StringComparer.Ordinal) { "inc", "llc", "co", "corp", "corporation", "company", "ltd", "as", "ou", "eesti" };

    /// <summary>True when every word of the name is generic ("Grocery Store", "Toidupood") or it has no words, so it names a kind of shop and no chain.</summary>
    public static bool IsGenericName(string? name) => Words(name).All(x => s_genericWords.Contains(x) || x.All(char.IsAsciiDigit));

    /// <summary>The words of a store name that identify it, in order. Falls back to every word when all of them are generic.</summary>
    public static IReadOnlyList<string> StoreTokens(string? name)
    {
        var all = Words(name);
        var specific = all.Where(x => !s_genericWords.Contains(x) && !x.All(char.IsAsciiDigit)).ToList();
        return specific.Count > 0 ? specific : all;
    }

    /// <summary>
    /// The key spellings of one chain share: "Co-op" and "COOP", "7-Eleven" and "7 Eleven", "Selver AS" and "SELVER", "Coop Eesti" and "Coop". "Maxima" and "Maxima X" do not. A suffix is dropped only after the first word, so "Co-op" keeps its "co".
    /// </summary>
    public static string ChainKey(string? chain)
    {
        var words = Words(chain);
        return string.Concat(words.Where((x, i) => i == 0 || !s_chainSuffixes.Contains(x)));
    }

    /// <summary>
    /// True when two names stand for the same shop: the identifying words of one are all among those of the other ("Rimi" and "Telliskivi Rimi", "Walmart Supercenter #2516" and "Walmart"). Two words of 4 letters or more also match when one starts with the other ("Ikarus" and "Ikaruse", "Hyper" and "Hypermarket"). The shorter side must have at least 3 letters or digits, so a lone "A" matches nothing.
    /// </summary>
    public static bool SameName(string? first, string? second)
    {
        if (string.IsNullOrWhiteSpace(first) || string.IsNullOrWhiteSpace(second))
        {
            return false;
        }

        var a = StoreTokens(first);
        var b = StoreTokens(second);
        if (a.Count == 0 || b.Count == 0)
        {
            return false;
        }

        var (shorter, longer) = a.Count <= b.Count ? (a, b) : (b, a);
        if (shorter.Sum(x => x.Length) < 3)
        {
            return false;
        }

        return shorter.All(x => longer.Any(y => SameWord(x, y))) || string.Concat(shorter) == string.Concat(longer);
    }

    private static bool SameWord(string first, string second)
        => first == second || (Math.Min(first.Length, second.Length) >= 4 && (first.StartsWith(second, StringComparison.Ordinal) || second.StartsWith(first, StringComparison.Ordinal)));

    /// <summary>Lower-case words with accents removed. An apostrophe joins ("Trader Joe's" gives "joes"); any other mark separates.</summary>
    public static List<string> Words(string? text)
    {
        if (string.IsNullOrWhiteSpace(text))
        {
            return [];
        }

        var builder = new StringBuilder(text.Length);
        foreach (var c in text.Normalize(NormalizationForm.FormD))
        {
            if (CharUnicodeInfo.GetUnicodeCategory(c) == UnicodeCategory.NonSpacingMark || c is '\'' or '’')
            {
                continue;
            }

            builder.Append(char.IsLetterOrDigit(c) ? char.ToLowerInvariant(Fold(c)) : ' ');
        }

        return builder.ToString().Split(' ', StringSplitOptions.RemoveEmptyEntries).ToList();
    }

    /// <summary>Letters that have no decomposition but are read as a plain one.</summary>
    private static char Fold(char c) => c switch
    {
        'ø' or 'Ø' => 'o',
        'ł' or 'Ł' => 'l',
        'đ' or 'Đ' => 'd',
        _ => c,
    };
}
