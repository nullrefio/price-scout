const count = new Intl.NumberFormat('en-GB');
const decimal = new Intl.NumberFormat('en-GB', { maximumFractionDigits: 1 });
const compact = new Intl.NumberFormat('en-US', { notation: 'compact', maximumFractionDigits: 1 });
const day = new Intl.DateTimeFormat('en-GB', {
  day: 'numeric',
  month: 'short',
  year: 'numeric',
  timeZone: 'UTC',
});

const dayTime = new Intl.DateTimeFormat('en-GB', {
  day: 'numeric',
  month: 'short',
  year: 'numeric',
  hour: '2-digit',
  minute: '2-digit',
  second: '2-digit',
  hourCycle: 'h23',
  timeZone: 'UTC',
});

export const NONE = '—';

/**
 * Reads an API date-time as a time in ms. The API's LocalDateTime is UTC with no zone suffix,
 * which JavaScript would read as the browser's local time, so a value with a time and no zone
 * gets a Z. Date-only values (days, months) are already UTC.
 */
export function parseApiTime(value: string): number {
  const zoned = /(Z|[+-]\d\d:?\d\d)$/i.test(value);
  return Date.parse(value.includes('T') && !zoned ? `${value}Z` : value);
}

export function formatCount(value: number | null | undefined): string {
  return value === null || value === undefined ? NONE : count.format(value);
}

export function formatDecimal(value: number | null | undefined): string {
  return value === null || value === undefined ? NONE : decimal.format(value);
}

export function formatDate(value: string | null | undefined): string {
  return value ? day.format(parseApiTime(value)) : NONE;
}

/** Date and time in UTC, to the second. */
export function formatDateTime(value: string | null | undefined): string {
  return value ? dayTime.format(parseApiTime(value)) : NONE;
}

export function formatDuration(seconds: number | null | undefined): string {
  if (seconds === null || seconds === undefined) {
    return NONE;
  }
  const total = Math.round(seconds);
  if (total < 60) {
    return `${total} s`;
  }
  const minutes = Math.floor(total / 60);
  if (minutes < 60) {
    return `${minutes} min ${total % 60} s`;
  }
  return `${Math.floor(minutes / 60)} h ${minutes % 60} min`;
}

/** How long before `now` something happened, in the largest whole unit. */
export function formatAge(since: string | null | undefined, now: string): string {
  if (!since) {
    return NONE;
  }
  const minutes = Math.max(0, Math.floor((parseApiTime(now) - parseApiTime(since)) / 60_000));
  if (minutes < 60) {
    return `${minutes} min`;
  }
  if (minutes < 60 * 24) {
    return `${Math.floor(minutes / 60)} h`;
  }
  const days = Math.floor(minutes / (60 * 24));
  return days === 1 ? '1 day' : `${days} days`;
}

export function formatShare(part: number, whole: number): string {
  return whole > 0 ? `${Math.round((part / whole) * 100)}%` : NONE;
}

export function formatMoney(value: number, currencyCode: string): string {
  try {
    return new Intl.NumberFormat('en-GB', { style: 'currency', currency: currencyCode }).format(
      value,
    );
  } catch {
    return `${value.toFixed(2)} ${currencyCode}`;
  }
}

/** US dollars. A model call costs a fraction of a cent, so small amounts keep four significant decimals. */
export function formatUsd(value: number | null | undefined): string {
  if (value === null || value === undefined) {
    return NONE;
  }
  const digits = value !== 0 && Math.abs(value) < 1 ? 4 : 2;
  return `$${value.toLocaleString('en-GB', { minimumFractionDigits: 2, maximumFractionDigits: digits })}`;
}

/** Bytes in the largest unit that keeps the number under 1000. */
export function formatBytes(bytes: number | null | undefined): string {
  if (bytes === null || bytes === undefined) {
    return NONE;
  }
  const units = ['B', 'KB', 'MB', 'GB'];
  let value = bytes;
  let unit = 0;
  while (value >= 1000 && unit < units.length - 1) {
    value /= 1000;
    unit++;
  }
  return `${decimal.format(value)} ${units[unit]}`;
}

/** Large token counts as 1.2M, 340K. */
export function formatCompact(value: number | null | undefined): string {
  return value === null || value === undefined ? NONE : compact.format(value);
}

export interface Change {
  text: string;
  direction: 'up' | 'down' | 'flat';
}

/** The change against the previous period, or null when there is no previous period. */
export function describeChange(
  current: number,
  previous: number | null | undefined,
): Change | null {
  if (previous === null || previous === undefined) {
    return null;
  }
  if (current === previous) {
    return { text: 'no change', direction: 'flat' };
  }
  const direction = current > previous ? 'up' : 'down';
  const difference = `${current > previous ? '+' : '−'}${count.format(Math.abs(current - previous))}`;
  // A share of nothing has no meaning, so only the difference is given.
  if (previous === 0) {
    return { text: difference, direction };
  }
  const percent = Math.round((Math.abs(current - previous) / previous) * 100);
  return { text: `${difference} (${percent}%)`, direction };
}
