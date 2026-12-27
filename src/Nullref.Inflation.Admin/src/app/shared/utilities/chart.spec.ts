import { fillDays } from './chart';

describe('fillDays', () => {
  it('adds a zero row for each missing day', () => {
    const rows = fillDays(
      [
        { date: '2026-12-16', values: [3] },
        { date: '2026-12-18', values: [5] },
      ],
      1,
    );

    expect(rows.map((r) => `${r.date}:${r.values[0]}`)).toEqual([
      '2026-12-16:3',
      '2026-12-17:0',
      '2026-12-18:5',
    ]);
  });

  it('returns nothing for no rows', () => {
    expect(fillDays([], 1)).toEqual([]);
  });
});
