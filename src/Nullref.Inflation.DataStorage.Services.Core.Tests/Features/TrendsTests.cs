using Nullref.Inflation.DataStorage.Services.Core.Features.Trends.Models;
using Nullref.Inflation.DataStorage.Services.Core.Features.Trends.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class TrendsTests
{
    private const int Last = 2026 * 12 + 10;

    private readonly List<MonthRow> _rows = [];
    private readonly List<ChainRow> _chains = [];
    private readonly Dictionary<Guid, ProductRow> _products = [];

    private Guid Product(string name, Func<int, (double Price, double Size)> monthly, int stores = 3, int prices = 4)
    {
        var id = Guid.NewGuid();
        _products.Add(id, new ProductRow(id, name, null, "Brand"));
        for (var i = 0; i < TrendsMath.Months; i++)
        {
            var month = Last - TrendsMath.Months + 1 + i;
            var (price, size) = monthly(i);
            _rows.Add(new MonthRow(id, UnitConstants.Gram, month / 12, month % 12 + 1, PriceTypeConstants.Regular, prices, stores, prices * Math.Log(price), prices * Math.Log(size)));
        }

        return id;
    }

    private TrendsOverviewModel Overview(Dictionary<string, int>? chainStores = null)
        => TrendsMath.Overview(_rows, _chains, chainStores ?? [], _products, Last);

    [Fact]
    public void Index_IsTheGeometricMeanOfEachProductsMoves()
    {
        // Two rise 1% a month and one stands still; an expensive one weighs no more than a cheap one.
        Product("Milk", i => (1 * Math.Pow(1.01, i), 500));
        Product("Eggs", i => (100 * Math.Pow(1.01, i), 500));
        Product("Butter", _ => (5, 500));

        var all = Overview().Index[0];

        Assert.Equal("all", all.Category);
        Assert.Equal(100m, all.Points[0].Value);
        Assert.Equal(TrendsMath.Months, all.Points.Count);
        Assert.Equal(12, all.MonthsCompared);
        Assert.Equal((decimal)Math.Round((Math.Pow(1.01, 8) - 1) * 100, 1), all.ChangePercent);
    }

    [Fact]
    public void ThinData_IsNotShown()
    {
        Product("Milk", i => (1 + i, 500), stores: 2);
        Product("Eggs", i => (1 + i, 500), stores: 1);
        Product("Butter", i => (1 + i, 500), stores: 2);

        var model = Overview();

        Assert.Empty(model.Index);
        Assert.Empty(model.Risers);
        // No trend, but the footer still counts the products the prices are for.
        Assert.Equal(3, model.ProductCount);
    }

    [Fact]
    public void ASmallerPackAtTheSamePrice_IsShrinkflation()
    {
        Product("Crackers", i => (3, i < 18 ? 500 : 450));
        // Smaller but cheaper by as much: not it. Nor is a pack that only got dearer.
        Product("Cookies", i => i < 18 ? (3, 500) : (2.7, 450));
        Product("Pretzels", i => (3 + i * 0.1, 500));

        var model = Overview();

        var shrunk = Assert.Single(model.Shrunk);
        Assert.Equal(1, model.ShrunkCount);
        Assert.Equal("Crackers", shrunk.Name);
        Assert.Equal(0.5m, shrunk.OldSize);
        Assert.Equal(0.45m, shrunk.NewSize);
        Assert.Equal(11.1m, shrunk.UnitPriceChangePercent);
    }

    [Fact]
    public void Movers_AreSplitIntoRisersAndFallers()
    {
        Product("Milk", i => (i < 12 ? 2 : 3, 500));
        Product("Eggs", i => (i < 12 ? 2 : 1, 500));

        var model = Overview();

        Assert.Equal(50m, Assert.Single(model.Risers).ChangePercent);
        Assert.Equal(-50m, Assert.Single(model.Fallers).ChangePercent);
    }

    [Fact]
    public void AChain_IsComparedOnTheProductsItSells_AndNeedsThreeStores()
    {
        for (var i = 0; i < TrendsMath.MinChainProducts; i++)
        {
            var id = Product($"Bread {i}", _ => (2, 1000));
            _chains.Add(new ChainRow("Cheap", id, UnitConstants.Gram, 3, 3 * (Math.Log(1.8) - Math.Log(1000))));
            _chains.Add(new ChainRow("Tiny", id, UnitConstants.Gram, 3, 3 * (Math.Log(1) - Math.Log(1000))));
        }

        var chain = Assert.Single(Overview(new() { ["Cheap"] = 3, ["Tiny"] = 2 }).Chains);

        Assert.Equal("Cheap", chain.Chain);
        Assert.Equal(-10m, chain.DifferencePercent);
    }

    [Theory]
    [InlineData("Vanilla Ice Cream", "frozen")]
    [InlineData("Sour Cream", "dairy")]
    [InlineData("Peanut Butter", "pantry")]
    [InlineData("Black Tea Bags", "drinks")]
    [InlineData("Ribeye Steak", "other")]
    [InlineData("Hamburger Buns", "bakery")]
    [InlineData("Salted Butter", "dairy")]
    [InlineData("Mozzarella Shreds", "dairy")]
    [InlineData("Deli Ham", "meat")]
    public void Categories_AreReadFromTheName(string name, string expected) => Assert.Equal(expected, ProductCategories.Of(name));
}
