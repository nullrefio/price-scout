namespace Nullref.Inflation.DataStorage.Services.Core.Features.Trends.Models;

public class TrendsQueryModel : AbstractValidatableModel, IModel
{
    /// <summary>The country with the most prices when not given.</summary>
    [MaxLength(DbEntity.Store.MaxLengthValues.CountryCode)]
    public string? CountryCode { get; set; }
}

/// <summary>Totals over everyone's prices. Nothing in it names a person, and no figure rests on fewer than three stores.</summary>
[ReadOnly(true)]
public class TrendsOverviewModel : AbstractValidatableModel, IModel
{
    public string CountryCode { get; internal set; } = string.Empty;
    public string CurrencyCode { get; internal set; } = string.Empty;
    public List<string> Countries { get; internal set; } = [];
    public int PriceCount { get; internal set; }
    public int ProductCount { get; internal set; }
    public int StoreCount { get; internal set; }

    /// <summary>"all" first, then each category that has enough prices.</summary>
    public List<PriceIndexModel> Index { get; internal set; } = [];

    public List<MoverModel> Risers { get; internal set; } = [];
    public List<MoverModel> Fallers { get; internal set; } = [];
    public int ShrunkCount { get; internal set; }
    public List<ShrunkProductModel> Shrunk { get; internal set; } = [];
    public List<ChainPriceModel> Chains { get; internal set; } = [];
    public List<SaleShareModel> Sales { get; internal set; } = [];
}

/// <summary>How prices have moved since the first month, which is 100.</summary>
public class PriceIndexModel
{
    public string Category { get; internal set; } = string.Empty;

    /// <summary>Over <see cref="MonthsCompared"/> months, ending at the last point.</summary>
    public decimal ChangePercent { get; internal set; }

    public int MonthsCompared { get; internal set; }
    public List<IndexPointModel> Points { get; internal set; } = [];
}

public class IndexPointModel
{
    public LocalDate Month { get; internal set; }
    public decimal Value { get; internal set; }
}

public abstract class TrendProductModel
{
    public Guid ProductId { get; internal set; }
    public string Name { get; internal set; } = string.Empty;
    public string? EnglishName { get; internal set; }
    public string? Brand { get; internal set; }

    /// <summary>Kilogram, litre or piece.</summary>
    public UnitConstants Unit { get; internal set; }
}

public class MoverModel : TrendProductModel
{
    public decimal ChangePercent { get; internal set; }
    public decimal UnitPrice { get; internal set; }
}

/// <summary>A pack that got smaller while its shelf price did not go down.</summary>
public class ShrunkProductModel : TrendProductModel
{
    /// <summary>In <see cref="TrendProductModel.Unit"/>.</summary>
    public decimal OldSize { get; internal set; }

    public decimal NewSize { get; internal set; }
    public decimal OldPrice { get; internal set; }
    public decimal NewPrice { get; internal set; }
    public decimal UnitPriceChangePercent { get; internal set; }
    public int StoreCount { get; internal set; }
    public int PriceCount { get; internal set; }
}

public class ChainPriceModel
{
    public string Chain { get; internal set; } = string.Empty;

    /// <summary>Against the typical price of the same products in all stores; negative is cheaper.</summary>
    public decimal DifferencePercent { get; internal set; }

    public int ProductCount { get; internal set; }
    public int StoreCount { get; internal set; }
}

public class SaleShareModel
{
    public string Category { get; internal set; } = string.Empty;
    public decimal Percent { get; internal set; }
    public int PriceCount { get; internal set; }
}
