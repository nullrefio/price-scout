import {
  formatDateTime,
  describeChange,
  formatAge,
  formatBytes,
  formatCompact,
  formatCount,
  formatDuration,
  formatMoney,
  formatShare,
  formatUsd,
  NONE,
  parseApiTime,
} from './format';

describe('format', () => {
  it('reads a time with no zone as UTC, whatever the browser zone', () => {
    expect(parseApiTime('2026-12-15T12:00:00')).toBe(Date.UTC(2026, 11, 15, 12));
    expect(parseApiTime('2026-12-15T12:00:00Z')).toBe(Date.UTC(2026, 11, 15, 12));
    expect(parseApiTime('2026-12-15T14:00:00+02:00')).toBe(Date.UTC(2026, 11, 15, 12));
    expect(parseApiTime('2026-12-15')).toBe(Date.UTC(2026, 11, 15));
  });

  it('shows a dash for a missing number, never zero', () => {
    expect(formatCount(null)).toBe(NONE);
    expect(formatCount(undefined)).toBe(NONE);
    expect(formatCount(0)).toBe('0');
    expect(formatDuration(null)).toBe(NONE);
    expect(formatShare(0, 0)).toBe(NONE);
  });

  it('formats durations in the largest useful units', () => {
    expect(formatDuration(42)).toBe('42 s');
    expect(formatDuration(125)).toBe('2 min 5 s');
    expect(formatDuration(3_900)).toBe('1 h 5 min');
  });

  it('gives the age against the time the figures were taken', () => {
    const now = '2026-12-15T12:00:00Z';
    expect(formatAge('2026-12-15T11:30:00Z', now)).toBe('30 min');
    expect(formatAge('2026-12-15T02:00:00Z', now)).toBe('10 h');
    expect(formatAge('2026-12-14T11:00:00Z', now)).toBe('1 day');
    expect(formatAge('2026-12-01T12:00:00Z', now)).toBe('14 days');
  });

  it('formats money in its own currency', () => {
    expect(formatMoney(2.5, 'EUR')).toBe('€2.50');
  });

  it('describes a change, with no percentage of nothing', () => {
    expect(describeChange(12, 10)).toEqual({ text: '+2 (20%)', direction: 'up' });
    expect(describeChange(5, 10)).toEqual({ text: '−5 (50%)', direction: 'down' });
    expect(describeChange(3, 0)).toEqual({ text: '+3', direction: 'up' });
    expect(describeChange(4, 4)).toEqual({ text: 'no change', direction: 'flat' });
    expect(describeChange(4, null)).toBeNull();
  });
});

describe('formatUsd, formatBytes and formatCompact', () => {
  it('keeps the decimals of a sub-cent cost', () => {
    expect(formatUsd(0.0004)).toBe('$0.0004');
    expect(formatUsd(12.5)).toBe('$12.50');
    expect(formatUsd(0)).toBe('$0.00');
    expect(formatUsd(null)).toBe('—');
  });

  it('scales bytes and large counts', () => {
    expect(formatBytes(512)).toBe('512 B');
    expect(formatBytes(1_500_000)).toBe('1.5 MB');
    expect(formatCompact(1_234_000)).toBe('1.2M');
    expect(formatBytes(undefined)).toBe('—');
  });
});

describe('formatDateTime', () => {
  it('shows an API time without a zone as UTC, to the second', () => {
    expect(formatDateTime('2026-12-18T19:42:05')).toBe('18 Dec 2026, 19:42:05');
  });

  it('shows a dash for no value', () => {
    expect(formatDateTime(null)).toBe('—');
  });
});
