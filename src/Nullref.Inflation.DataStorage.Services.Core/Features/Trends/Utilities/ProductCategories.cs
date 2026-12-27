namespace Nullref.Inflation.DataStorage.Services.Core.Features.Trends.Utilities;

/// <summary>The kind of grocery, guessed from the English words of a name. Products carry no category of their own.</summary>
public static class ProductCategories
{
    public const string All = "all";
    public const string Other = "other";

    // First match wins, so the narrower words come before the wider ones ("ice cream" before "cream").
    private static readonly (string Category, string[] Words)[] Rules =
    [
        ("frozen", ["frozen", "ice cream", "pizza", "waffle"]),
        ("baby", ["diaper", "baby", "dog ", "cat ", "pet "]),
        ("household", ["towel", "bath tissue", "toilet", "detergent", "dish soap", "trash", "foil", "cleaner", "sponge"]),
        ("personal", ["shampoo", "toothpaste", "toothbrush", "deodorant", "soap", "body wash"]),
        ("snacks", ["chips", "cookie", "cracker", "granola", "pretzel", "nuts", "chocolate bar", "fruit snack", "candy"]),
        ("bakery", ["bread", "bun", "tortilla", "bagel", "muffin"]),
        ("pantry", ["peanut butter", "soup", "broth", "sauce", "salsa", "applesauce", "cereal", "flakes", "oats", "pasta", "spaghetti", "noodle", "rice", "flour", "sugar", "oil", "jelly", "honey", "salt ", "pepper", "beans", "tomatoes", "tuna", "macaroni", "ketchup", "mayonnaise", "pancake mix"]),
        ("meat", ["bacon", "beef", "chicken", "ham ", "hot dog", "pork", "sausage", "salmon", "fish", "turkey"]),
        ("drinks", ["juice", "cola", "water", "coffee", "tea ", "lemonade", "drink", "soda", "beer", "wine"]),
        ("dairy", ["milk", "egg", "butter", "cheese", "mozzarella", "yogurt", "cream", "half and half"]),
    ];

    public static string Of(string? name)
    {
        var text = " " + (name ?? string.Empty).ToLowerInvariant() + " ";
        foreach (var (category, words) in Rules)
        {
            // A word counts from its start, so "tea" does not match "steak".
            if (words.Any(word => text.Contains(" " + word)))
            {
                return category;
            }
        }

        return Other;
    }
}
