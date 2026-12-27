using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Utilities;
using Nullref.Inflation.DataStorage.Services.Core.Features.Profile.Utilities;

namespace Nullref.Inflation.DataStorage.Services.Core.Tests.Features;

public class PriceQualityTests
{
    private static readonly Guid Shopper = Guid.NewGuid();
    private static readonly Guid Shop = Guid.NewGuid();

    private static PricePoint Point(Guid contributorId, int day, int hour, decimal price, decimal grams = 500)
        => new(contributorId, Shop, new DateTime(2026, 11, day, hour, 0, 0, DateTimeKind.Utc), price, "EUR", grams, UnitConstants.Gram, "EE");

    [Fact]
    public void Monthly_SameShopperSameStoreSameDay_CountsOnceWithTheLast()
    {
        var month = Assert.Single(PriceStatistics.Monthly([Point(Shopper, 3, 9, 9.00m), Point(Shopper, 3, 10, 1.00m), Point(Guid.NewGuid(), 3, 11, 2.00m)]));

        Assert.Equal(2, month.ObservationCount);
        Assert.Equal(3.0m, month.MedianUnitPrice);
        Assert.Equal(0.5m, month.PackSize);
    }

    [Theory]
    [InlineData(new[] { 14, 7 }, 2, 2)]
    [InlineData(new[] { 7, 1 }, 0, 2)]
    [InlineData(new[] { 1 }, 0, 0)]
    public void ScanWeeks_CountsWeeksInARow(int[] days, int thisWeek, int streak)
    {
        // Monday 14 December 2026. A day listed for this week is scanned twice.
        var times = days.SelectMany(x => Enumerable.Repeat(new DateTime(2026, 12, x, 8, 0, 0), x >= 14 ? 2 : 1));

        Assert.Equal((thisWeek, streak), ScanWeeks.Count(times, new DateTime(2026, 12, 16, 12, 0, 0)));
    }
}
