import { PriceTrendModel } from '@app/api/models/price-trend-model';
import { TrendPoint } from '@shared/components/trend-chart';
import { formatCount, formatDecimal, formatMoney } from '@shared/utilities/format';

export interface TrendGroup {
  heading: string;
  points: TrendPoint[];
}

const UNIT_LABELS: Record<string, string> = {
  Gram: 'g',
  Kilogram: 'kg',
  Millilitre: 'ml',
  Litre: 'l',
  Piece: 'piece',
};

const month = new Intl.DateTimeFormat('en-GB', {
  month: 'short',
  year: 'numeric',
  timeZone: 'UTC',
});

/** One group per country, currency and unit, which are never comparable with each other. */
export function toTrendGroups(rows: PriceTrendModel[]): TrendGroup[] {
  const groups = new Map<string, TrendGroup>();
  for (const row of rows) {
    const heading = `${row.countryCode}: ${row.currencyCode} per ${UNIT_LABELS[row.unit] ?? row.unit}`;
    const group = groups.get(heading) ?? { heading, points: [] };
    group.points.push({
      label: month.format(new Date(row.month)),
      value: row.medianUnitPrice,
      text: formatMoney(row.medianUnitPrice, row.currencyCode),
      note: `${formatCount(row.observationCount)} ${row.observationCount === 1 ? 'observation' : 'observations'}, pack ${formatDecimal(row.packSize)} ${UNIT_LABELS[row.unit] ?? row.unit}`,
      observations: formatCount(row.observationCount),
      packSize: `${formatDecimal(row.packSize)} ${UNIT_LABELS[row.unit] ?? row.unit}`,
    });
    groups.set(heading, group);
  }
  return [...groups.values()];
}
