import { Component, computed, inject } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { StatisticsService } from '@app/api/services/statistics.service';
import { RangeService } from '@core/range/range.service';
import { ColumnChart, Series } from '@shared/components/column-chart';
import { LoadState } from '@shared/components/load-state';
import { StatTile } from '@shared/components/stat-tile';
import { describeChange, formatAge, formatCount } from '@shared/utilities/format';

@Component({
  selector: 'app-overview-page',
  imports: [ColumnChart, LoadState, StatTile],
  templateUrl: './overview.page.html',
})
export class OverviewPage {
  private readonly statistics = inject(StatisticsService);
  private readonly range = inject(RangeService);

  protected readonly summary = rxResource({
    params: () => ({ Days: this.range.days() }),
    stream: ({ params }) => this.statistics.apiV1StatisticsSummaryGet(params),
  });
  protected readonly activity = rxResource({
    params: () => ({ Days: this.range.days() }),
    stream: ({ params }) => this.statistics.apiV1StatisticsActivityGet(params),
  });

  private readonly days = computed(() =>
    this.activity.hasValue() ? (this.activity.value().items ?? []) : [],
  );

  protected readonly registrations = computed(() =>
    this.days().map((d) => ({ date: d.date, values: [d.registrations] })),
  );
  protected readonly captures = computed(() =>
    this.days().map((d) => ({
      date: d.date,
      values: [d.capturesAccepted, d.capturesNeedsReview, d.capturesRejected, d.capturesPending],
    })),
  );
  protected readonly products = computed(() =>
    this.days().map((d) => ({ date: d.date, values: [d.products] })),
  );
  protected readonly observations = computed(() =>
    this.days().map((d) => ({ date: d.date, values: [d.observations] })),
  );
  protected readonly userStores = computed(() =>
    this.days().map((d) => ({ date: d.date, values: [d.userStores] })),
  );
  protected readonly sessions = computed(() =>
    this.days().map((d) => ({ date: d.date, values: [d.sessions] })),
  );

  protected readonly single: Record<string, Series[]> = {
    registrations: [{ label: 'Registrations', color: '--color-series' }],
    products: [{ label: 'New products', color: '--color-series' }],
    observations: [{ label: 'Price data points', color: '--color-series' }],
    userStores: [{ label: 'Stores added by users', color: '--color-series' }],
    sessions: [{ label: 'Scan sessions', color: '--color-series' }],
  };
  protected readonly statuses: Series[] = [
    { label: 'Accepted', color: '--color-good' },
    { label: 'Needs review', color: '--color-warning' },
    { label: 'Failed', color: '--color-critical' },
    { label: 'Pending', color: '--color-pending' },
  ];

  protected readonly count = formatCount;
  protected readonly age = formatAge;
  protected readonly change = describeChange;
}
