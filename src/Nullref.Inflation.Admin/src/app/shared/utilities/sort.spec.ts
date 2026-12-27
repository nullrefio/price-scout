import { sortBy } from './sort';

describe('sortBy', () => {
  it('sorts numbers as numbers and leaves missing values last both ways', () => {
    const rows = [{ n: 10 }, { n: null }, { n: 9 }];
    expect(sortBy(rows, (r) => r.n, false).map((r) => r.n)).toEqual([9, 10, null]);
    expect(sortBy(rows, (r) => r.n, true).map((r) => r.n)).toEqual([10, 9, null]);
  });
});
