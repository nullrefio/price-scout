import { Component, computed, inject } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { SessionStoreModel } from '@app/api/models/session-store-model';
import { StatisticsService } from '@app/api/services/statistics.service';
import { RangeService } from '@core/range/range.service';
import { BarList } from '@shared/components/bar-list';
import { Column, DataTable } from '@shared/components/data-table';
import { LoadState } from '@shared/components/load-state';
import { StatTile } from '@shared/components/stat-tile';
import { formatCount, formatDecimal, formatDuration, formatShare } from '@shared/utilities/format';

@Component({
  selector: 'app-sessions-page',
  imports: [BarList, DataTable, LoadState, StatTile],
  templateUrl: './sessions.page.html',
})
export class SessionsPage {
  private readonly statistics = inject(StatisticsService);
  private readonly range = inject(RangeService);

  protected readonly sessions = rxResource({
    params: () => ({ Days: this.range.days() }),
    stream: ({ params }) => this.statistics.apiV1StatisticsSessionGet(params),
  });

  private readonly data = computed(() =>
    this.sessions.hasValue() ? this.sessions.value() : undefined,
  );
  protected readonly byScanCount = computed(() => this.data()?.byScanCount ?? []);
  protected readonly byDuration = computed(() => this.data()?.byDuration ?? []);
  protected readonly stores = computed(() => this.data()?.topStores ?? []);

  protected readonly storeColumns: Column<SessionStoreModel>[] = [
    { heading: 'Store', value: (s) => s.name },
    { heading: 'Chain', value: (s) => s.chain },
    { heading: 'Town', value: (s) => s.city },
    { heading: 'Country', value: (s) => s.countryCode },
    { heading: 'Sessions', value: (s) => s.sessions, numeric: true },
    { heading: 'Scans', value: (s) => s.scans, numeric: true },
  ];

  protected readonly count = formatCount;
  protected readonly decimal = formatDecimal;
  protected readonly duration = formatDuration;
  protected readonly share = formatShare;
}
