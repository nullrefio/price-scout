export interface DayValues {
  /** ISO date, "2026-12-15". */
  date: string;
  values: number[];
}

export interface Bucket extends DayValues {
  /** The last day the bucket covers. */
  end: string;
}

export type BucketSize = 'day' | 'week' | 'month';

export function bucketSize(days: number): BucketSize {
  if (days <= 92) {
    return 'day';
  }
  return days <= 731 ? 'week' : 'month';
}

/** Sums daily rows into weeks or months when there are too many days to draw one column each. */
export function toBuckets(rows: DayValues[]): Bucket[] {
  const size = bucketSize(rows.length);
  const buckets: Bucket[] = [];
  rows.forEach((row, index) => {
    const last = buckets[buckets.length - 1];
    const joins =
      last !== undefined &&
      (size === 'week'
        ? index % 7 !== 0
        : size === 'month' && last.date.slice(0, 7) === row.date.slice(0, 7));
    if (joins) {
      last.end = row.date;
      last.values = last.values.map((value, i) => value + row.values[i]);
    } else {
      buckets.push({ date: row.date, end: row.date, values: [...row.values] });
    }
  });
  return buckets;
}

/** A round number at or above the largest value, for the top of an axis. */
export function niceMax(value: number): number {
  if (value <= 0) {
    return 1;
  }
  const step = 10 ** Math.floor(Math.log10(value));
  const nice = [1, 2, 2.5, 5, 10].find((factor) => factor * step >= value) ?? 10;
  return nice * step;
}

/** Adds a zero row for every day with none, so a chart's columns stand for consecutive days. */
export function fillDays(rows: DayValues[], width: number): DayValues[] {
  if (rows.length === 0) {
    return [];
  }
  const byDate = new Map(rows.map((row) => [row.date, row.values]));
  const dates = [...byDate.keys()].sort();
  const result: DayValues[] = [];
  const end = Date.parse(dates[dates.length - 1]);
  for (let at = Date.parse(dates[0]); at <= end; at += 86_400_000) {
    const date = new Date(at).toISOString().slice(0, 10);
    result.push({ date, values: byDate.get(date) ?? new Array<number>(width).fill(0) });
  }
  return result;
}
