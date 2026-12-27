import { UnitConstants } from '@app/api/models/unit-constants';
import { toTrendGroups } from './trend-groups';

describe('toTrendGroups', () => {
  it('keeps each country, currency and unit apart', () => {
    const row = {
      month: '2026-11-01',
      countryCode: 'EE',
      currencyCode: 'EUR',
      unit: UnitConstants.Kilogram,
      medianUnitPrice: 4,
      packSize: 0.5,
      observationCount: 2,
    };

    const groups = toTrendGroups([
      row,
      { ...row, month: '2026-12-01' },
      { ...row, unit: UnitConstants.Litre },
      { ...row, countryCode: 'US', currencyCode: 'USD' },
    ]);

    expect(groups.map((g) => g.heading)).toEqual([
      'EE: EUR per kg',
      'EE: EUR per l',
      'US: USD per kg',
    ]);
    expect(groups[0].points.map((p) => p.label)).toEqual(['Nov 2026', 'Dec 2026']);
  });
});
