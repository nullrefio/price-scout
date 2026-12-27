# How the trend figures are worked out

`TrendsService` and `TrendsMath`, `GET /api/v1/trends/overview`.

- One country and currency at a time; the one with the most prices unless asked. Currencies are never mixed.
- The last 24 months, counted back from the newest price.
- A product's month is the geometric mean of its unit price (per kg, litre or piece), regular prices only.
- **A month counts only with at least 3 different stores.** Thinner months are dropped, so no figure shows one person's shopping.
- **Index:** each month moves by the geometric mean of the month-on-month moves of the products seen in both months (chained matched products, capped at double or half), starting at 100. A product appearing or vanishing does not move it.
- **Biggest changes:** the last 3 months against the same 3 months a year earlier.
- **Smaller packs:** pack at least 3% smaller than earlier in the year, shelf price no more than 3% lower.
- **Chains:** last 6 months, each product's price in the chain against its price everywhere; needs 3 stores and 5 products.
- **On sale:** share of recorded prices that were promotions.
- A category needs 3 products to have its own line.

## Speed
The database groups by product and month; the rest is done in memory and kept for 10 minutes per country.
On the local mock data (204,041 prices): 1.4 s the first time after start, about 0.8 s after that, 1 ms from the cache.
No new tables or indexes. It reads the whole window each time, so at millions of prices it needs a month-total table.

Unlike this screen, the older product price-history screen has no 3-store rule.
