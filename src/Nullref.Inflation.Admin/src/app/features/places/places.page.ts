import { Component, computed, inject } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { GeoCountModel } from '@app/api/models/geo-count-model';
import { TopContributorModel } from '@app/api/models/top-contributor-model';
import { TopStoreModel } from '@app/api/models/top-store-model';
import { StatisticsService } from '@app/api/services/statistics.service';
import { RangeService } from '@core/range/range.service';
import { BarList } from '@shared/components/bar-list';
import { Column, DataTable } from '@shared/components/data-table';
import { LoadState } from '@shared/components/load-state';
import { formatDate } from '@shared/utilities/format';

@Component({
  selector: 'app-places-page',
  imports: [BarList, DataTable, LoadState],
  templateUrl: './places.page.html',
})
export class PlacesPage {
  private readonly statistics = inject(StatisticsService);
  private readonly range = inject(RangeService);

  protected readonly breakdown = rxResource({
    params: () => ({ Days: this.range.days() }),
    stream: ({ params }) => this.statistics.apiV1StatisticsBreakdownGet(params),
  });

  private readonly data = computed(() =>
    this.breakdown.hasValue() ? this.breakdown.value() : undefined,
  );
  protected readonly countries = computed(() => this.data()?.byCountry ?? []);
  protected readonly regions = computed(() => this.data()?.byRegion ?? []);
  protected readonly towns = computed(() => this.data()?.byCity ?? []);
  protected readonly currencies = computed(() => this.data()?.byCurrency ?? []);
  protected readonly priceTypes = computed(() => this.data()?.byPriceType ?? []);
  protected readonly stores = computed(() => this.data()?.topStores ?? []);
  protected readonly contributors = computed(() => this.data()?.topContributors ?? []);

  protected readonly countryColumns = geoColumns('Country', (g) => g.countryCode);
  protected readonly regionColumns = geoColumns('Region', (g) => g.name, true);
  protected readonly townColumns = geoColumns('Town', (g) => g.name, true);

  protected readonly storeColumns: Column<TopStoreModel>[] = [
    { heading: 'Store', value: (s) => s.name },
    { heading: 'Chain', value: (s) => s.chain },
    { heading: 'Town', value: (s) => s.city },
    { heading: 'Country', value: (s) => s.countryCode },
    { heading: 'Data points', value: (s) => s.observations, numeric: true },
    { heading: 'Users', value: (s) => s.contributors, numeric: true },
  ];

  protected readonly contributorColumns: Column<TopContributorModel>[] = [
    { heading: 'User id', value: (c) => c.contributorId },
    { heading: 'Captures', value: (c) => c.captures, numeric: true },
    { heading: 'Accepted', value: (c) => c.accepted, numeric: true },
    { heading: 'Needs review', value: (c) => c.needsReview, numeric: true },
    {
      heading: 'Last capture',
      value: (c) => c.lastCaptureAt,
      text: (c) => formatDate(c.lastCaptureAt),
    },
    { heading: 'State', value: (c) => (c.isBlocked ? 'Blocked' : 'Active') },
  ];
}

function geoColumns(
  heading: string,
  name: (row: GeoCountModel) => string | null | undefined,
  withCountry = false,
): Column<GeoCountModel>[] {
  return [
    { heading, value: name },
    ...(withCountry
      ? [{ heading: 'Country', value: (row: GeoCountModel) => row.countryCode }]
      : []),
    { heading: 'Data points', value: (row) => row.observations, numeric: true },
    { heading: 'Stores', value: (row) => row.stores, numeric: true },
    { heading: 'Users', value: (row) => row.contributors, numeric: true },
  ];
}
