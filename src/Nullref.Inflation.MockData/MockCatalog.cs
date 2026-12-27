namespace Nullref.Inflation.MockData;

public enum MockProductTier
{
    Staple,
    Common,
    Occasional,
}

/// <summary>A made-up product. <see cref="BasePrice"/> is its US dollar price in the first month before any regional difference.</summary>
public record MockProduct(int Index, Guid Id, string Barcode, string Brand, string Name, decimal Quantity, UnitConstants Unit, double BasePrice, double AnnualRate, MockProductTier Tier, string Category, int? ShrinkMonth, decimal ShrunkQuantity, int? PriceCutMonth)
{
    /// <summary>The pack on the shelf in one month.</summary>
    public decimal Size(int month) => month >= ShrinkMonth ? ShrunkQuantity : Quantity;
}

/// <summary>100 kinds of grocery, each from four invented brands: 400 products.</summary>
public static class MockCatalog
{
    public const int StapleCount = 60;
    public const int CommonCount = 140;
    public const double MinAnnualRate = 0.02;
    public const double MaxAnnualRate = 0.05;

    /// <summary>GS1 keeps prefix 952 for demonstrations and examples, so no real product can have one of these codes.</summary>
    public const string BarcodePrefix = "952";

    private record Kind(string Category, string Name, double Price, int Quantity, UnitConstants Unit);

    private static readonly Dictionary<string, string[]> Brands = new()
    {
        ["Dairy"] = ["Meadow Lane", "Blue Barn", "Clover Ridge", "Juniper Hollow"],
        ["Bakery"] = ["Hearthstone", "Golden Crust", "Miller's Porch", "Sunrise Oven"],
        ["Meat"] = ["Prairie Cut", "Red Gate", "Harbor Catch", "Smokehouse Row"],
        ["Pantry"] = ["Copper Kettle", "Pantry Peak", "Homestead", "Old Orchard Road"],
        ["Frozen"] = ["Frostfield", "North Pantry", "Polar Spoon", "Ice House"],
        ["Drinks"] = ["Silver Spring", "Morning Ridge", "Fizzworks", "Canyon Brew"],
        ["Snacks"] = ["Crunch Union", "Porch Swing", "Trail Post", "Little Comet"],
        ["Household"] = ["Brightwell", "Clearway", "Sturdy Home", "Fresh Harbor"],
        ["Personal"] = ["Kindred", "Pure Lark", "Everyday Elm", "Softwater"],
        ["Baby and pet"] = ["Tiny Acorn", "Good Paws", "Lullaby Field", "Waggle"],
    };

    private const UnitConstants G = UnitConstants.Gram;
    private const UnitConstants Ml = UnitConstants.Millilitre;
    private const UnitConstants Pc = UnitConstants.Piece;

    // The first 60 are the staples every shopper records each month, so they come first.
    private static readonly Kind[] Kinds =
    [
        new("Dairy", "Whole Milk", 3.79, 3785, Ml), new("Dairy", "2% Milk", 3.69, 3785, Ml), new("Dairy", "Large Eggs", 3.49, 12, Pc), new("Dairy", "Salted Butter", 4.79, 454, G),
        new("Dairy", "Cheddar Cheese", 3.29, 227, G), new("Dairy", "American Cheese Slices", 3.19, 340, G), new("Dairy", "Plain Yogurt", 2.79, 907, G), new("Dairy", "Sour Cream", 2.29, 454, G),
        new("Dairy", "Cream Cheese", 2.69, 227, G), new("Bakery", "White Sandwich Bread", 2.49, 567, G), new("Bakery", "Wheat Bread", 3.29, 567, G), new("Bakery", "Hamburger Buns", 2.39, 8, Pc),
        new("Bakery", "Flour Tortillas", 2.99, 10, Pc), new("Bakery", "Plain Bagels", 3.39, 6, Pc), new("Meat", "Sliced Bacon", 6.49, 454, G), new("Meat", "Ground Beef", 5.99, 454, G),
        new("Meat", "Chicken Breast", 9.49, 1134, G), new("Meat", "Deli Ham", 4.99, 454, G), new("Meat", "Hot Dogs", 3.49, 454, G), new("Pantry", "Spaghetti", 1.49, 454, G),
        new("Pantry", "Marinara Sauce", 2.79, 680, G), new("Pantry", "Long Grain Rice", 3.29, 907, G), new("Pantry", "All-Purpose Flour", 3.19, 2268, G), new("Pantry", "Granulated Sugar", 3.49, 1814, G),
        new("Pantry", "Vegetable Oil", 4.29, 1420, Ml), new("Pantry", "Peanut Butter", 3.19, 454, G), new("Pantry", "Grape Jelly", 2.59, 510, G), new("Pantry", "Toasted Oat Cereal", 4.19, 510, G),
        new("Pantry", "Corn Flakes", 3.59, 510, G), new("Pantry", "Old-Fashioned Oats", 3.79, 1190, G), new("Pantry", "Chicken Noodle Soup", 1.39, 305, G), new("Pantry", "Diced Tomatoes", 1.19, 411, G),
        new("Pantry", "Black Beans", 1.09, 425, G), new("Pantry", "Tuna in Water", 1.29, 142, G), new("Pantry", "Macaroni and Cheese", 1.25, 206, G), new("Pantry", "Tomato Ketchup", 3.29, 907, G),
        new("Pantry", "Mayonnaise", 4.49, 887, Ml), new("Frozen", "Frozen Pepperoni Pizza", 5.49, 600, G), new("Frozen", "Frozen Mixed Vegetables", 1.99, 454, G), new("Frozen", "Vanilla Ice Cream", 4.99, 1420, Ml),
        new("Frozen", "Frozen French Fries", 3.49, 907, G), new("Frozen", "Frozen Waffles", 2.89, 10, Pc), new("Drinks", "Orange Juice", 3.99, 1537, Ml), new("Drinks", "Apple Juice", 2.99, 1893, Ml),
        new("Drinks", "Cola", 2.29, 2000, Ml), new("Drinks", "Drinking Water", 4.49, 12000, Ml), new("Drinks", "Ground Coffee", 8.99, 340, G), new("Drinks", "Black Tea Bags", 3.49, 100, Pc),
        new("Snacks", "Potato Chips", 3.99, 227, G), new("Snacks", "Tortilla Chips", 3.79, 312, G), new("Snacks", "Sandwich Cookies", 3.99, 405, G), new("Snacks", "Saltine Crackers", 2.99, 454, G),
        new("Snacks", "Granola Bars", 3.49, 6, Pc), new("Household", "Paper Towels", 9.99, 6, Pc), new("Household", "Bath Tissue", 10.99, 12, Pc), new("Household", "Laundry Detergent", 11.49, 2720, Ml),
        new("Household", "Dish Soap", 2.99, 532, Ml), new("Personal", "Shampoo", 4.99, 355, Ml), new("Personal", "Toothpaste", 3.49, 136, G), new("Baby and pet", "Dry Dog Food", 13.99, 6800, G),

        new("Dairy", "Mozzarella Shreds", 3.19, 227, G), new("Dairy", "Cottage Cheese", 2.99, 454, G), new("Dairy", "Half and Half", 2.89, 946, Ml), new("Dairy", "Almond Milk", 3.49, 1892, Ml),
        new("Bakery", "English Muffins", 3.19, 6, Pc), new("Bakery", "Chocolate Chip Muffins", 4.49, 4, Pc), new("Meat", "Pork Chops", 5.49, 680, G), new("Meat", "Breakfast Sausage", 3.99, 454, G),
        new("Meat", "Frozen Salmon Fillets", 9.99, 454, G), new("Pantry", "Olive Oil", 8.49, 500, Ml), new("Pantry", "Honey", 4.99, 340, G), new("Pantry", "Iodized Salt", 1.19, 737, G),
        new("Pantry", "Ground Black Pepper", 3.99, 85, G), new("Pantry", "Chicken Broth", 2.19, 907, Ml), new("Pantry", "Ramen Noodles", 2.49, 6, Pc), new("Pantry", "Applesauce", 2.79, 652, G),
        new("Pantry", "Salsa", 3.29, 454, G), new("Pantry", "Pancake Mix", 2.99, 907, G), new("Frozen", "Frozen Chicken Nuggets", 6.99, 822, G), new("Frozen", "Frozen Burritos", 4.99, 8, Pc),
        new("Drinks", "Lemonade", 2.49, 1537, Ml), new("Drinks", "Sports Drink", 5.99, 8, Pc), new("Drinks", "Sparkling Water", 4.29, 8, Pc), new("Snacks", "Pretzels", 3.29, 454, G),
        new("Snacks", "Mixed Nuts", 7.99, 425, G), new("Snacks", "Chocolate Bar", 1.79, 100, G), new("Snacks", "Fruit Snacks", 2.99, 10, Pc), new("Household", "Trash Bags", 8.99, 40, Pc),
        new("Household", "Aluminum Foil", 4.49, 1, Pc), new("Household", "All-Purpose Cleaner", 3.29, 946, Ml), new("Household", "Sponges", 2.99, 3, Pc), new("Personal", "Bar Soap", 5.49, 8, Pc),
        new("Personal", "Deodorant", 4.79, 76, G), new("Personal", "Body Wash", 5.99, 532, Ml), new("Personal", "Toothbrush", 3.29, 2, Pc), new("Baby and pet", "Diapers", 12.99, 36, Pc),
        new("Baby and pet", "Baby Wipes", 2.99, 72, Pc), new("Baby and pet", "Cat Litter", 9.49, 6350, G), new("Baby and pet", "Wet Cat Food", 8.49, 12, Pc), new("Baby and pet", "Dog Treats", 5.99, 454, G),
    ];

    private static readonly double[] BrandPrice = [1.0, 0.82, 1.15, 0.95];
    private static readonly double[] BrandSize = [1.0, 1.0, 2.0, 0.5];

    public static IReadOnlyList<MockProduct> Products { get; } = Build();

    /// <summary>Food rises faster than the rest, within the same bounds.</summary>
    private static double Rate(string category, int index) => category is "Household" or "Personal" or "Baby and pet"
        ? Stable.Between($"rate:{index}", MinAnnualRate, 0.03)
        : Stable.Between($"rate:{index}", 0.032, MaxAnnualRate);

    private static List<MockProduct> Build()
    {
        var products = new List<MockProduct>();
        for (var brand = 0; brand < BrandPrice.Length; brand++)
        {
            for (var k = 0; k < Kinds.Length; k++)
            {
                var kind = Kinds[k];
                var index = products.Count;
                // A count of one, two or three cannot be halved.
                var size = kind.Unit == Pc && kind.Quantity < 4 ? 1.0 : BrandSize[brand];
                var payload = BarcodePrefix + (100_000_000 + k * 10 + brand);
                var tier = index < StapleCount ? MockProductTier.Staple : index < StapleCount + CommonCount ? MockProductTier.Common : MockProductTier.Occasional;
                var quantity = (decimal)Math.Round(kind.Quantity * size);
                // One product in seventeen gets smaller in the second year, and one in thirty-seven is marked down for good.
                var shrinks = index % 17 == 5 && kind.Unit != Pc;
                products.Add(new MockProduct(
                    index,
                    Stable.Id($"product:{index}"),
                    payload + Gtin.CheckDigit(payload),
                    Brands[kind.Category][brand],
                    kind.Name,
                    quantity,
                    kind.Unit,
                    // A bigger pack costs less per gram.
                    kind.Price * BrandPrice[brand] * Math.Pow(size, 0.85),
                    Rate(kind.Category, index),
                    tier,
                    kind.Category,
                    shrinks ? 13 + Stable.Next($"shrink-month:{index}", 9) : null,
                    shrinks ? Math.Round(quantity * (decimal)Stable.Between($"shrink-size:{index}", 0.85, 0.93)) : quantity,
                    index % 37 == 11 ? 14 + Stable.Next($"cut-month:{index}", 6) : null));
            }
        }

        return products;
    }
}
