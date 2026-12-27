import { Component, computed, inject } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { UploadLeaderModel } from '@app/api/models/upload-leader-model';
import { AiModelUsageModel } from '@app/api/models/ai-model-usage-model';
import { StatisticsService } from '@app/api/services/statistics.service';
import { RangeService } from '@core/range/range.service';
import { BarList } from '@shared/components/bar-list';
import { ColumnChart, Series } from '@shared/components/column-chart';
import { Column, DataTable } from '@shared/components/data-table';
import { LoadState } from '@shared/components/load-state';
import { StackBar, StackPart } from '@shared/components/stack-bar';
import { StatTile } from '@shared/components/stat-tile';
import { fillDays } from '@shared/utilities/chart';
import {
  formatBytes,
  formatCompact,
  formatCount,
  formatDecimal,
  formatShare,
  formatUsd,
} from '@shared/utilities/format';

const OUTCOME_COLORS: Record<string, string> = {
  Succeeded: '--color-good',
  Unusable: '--color-warning',
  Refused: '--color-critical',
  Failed: '--color-critical',
  Cancelled: '--color-pending',
};

@Component({
  selector: 'app-ai-page',
  imports: [BarList, ColumnChart, DataTable, LoadState, StackBar, StatTile],
  templateUrl: './ai.page.html',
})
export class AiPage {
  private readonly statistics = inject(StatisticsService);
  private readonly range = inject(RangeService);

  protected readonly usage = rxResource({
    params: () => ({ Days: this.range.days() }),
    stream: ({ params }) => this.statistics.apiV1StatisticsAiGet(params),
  });

  private readonly data = computed(() => (this.usage.hasValue() ? this.usage.value() : undefined));

  protected readonly daily = computed(() => this.data()?.daily ?? []);
  protected readonly costRows = computed(() =>
    fillDays(
      this.daily().map((d) => ({ date: d.date, values: [d.reportedCostUsd] })),
      1,
    ),
  );
  protected readonly callRows = computed(() =>
    fillDays(
      this.daily().map((d) => ({ date: d.date, values: [d.calls] })),
      1,
    ),
  );
  protected readonly tokenRows = computed(() =>
    fillDays(
      this.daily().map((d) => ({ date: d.date, values: [d.tokens] })),
      1,
    ),
  );
  protected readonly operations = computed(() => this.data()?.byOperation ?? []);
  protected readonly outcomes = computed<StackPart[]>(() =>
    (this.data()?.byOutcome ?? []).map((o) => ({
      label: o.label,
      count: o.count,
      color: OUTCOME_COLORS[o.label] ?? '--color-pending',
    })),
  );
  protected readonly uploaders = computed(() => this.data()?.topUploaders ?? []);
  private readonly uploadedTotal = computed(() =>
    this.uploaders().reduce((sum, u) => sum + u.uploadedBytes, 0),
  );
  protected readonly uploaderColumns: Column<UploadLeaderModel>[] = [
    {
      heading: 'User',
      value: (u) => u.contributorId,
      text: (u) => u.contributorId.slice(0, 8) + (u.isBlocked ? ' (blocked)' : ''),
    },
    {
      heading: 'Images',
      value: (u) => u.images,
      text: (u) => formatCount(u.images),
      numeric: true,
    },
    {
      heading: 'Uploaded',
      value: (u) => u.uploadedBytes,
      text: (u) => formatBytes(u.uploadedBytes),
      numeric: true,
    },
    {
      heading: 'Per image',
      value: (u) => u.uploadedBytes / u.images,
      text: (u) => formatBytes(u.uploadedBytes / u.images),
      numeric: true,
    },
    {
      heading: 'Stored on server',
      value: (u) => u.storedBytes,
      text: (u) => formatBytes(u.storedBytes),
      numeric: true,
    },
    {
      heading: 'Share of this list',
      value: (u) => u.uploadedBytes,
      text: (u) => formatShare(u.uploadedBytes, this.uploadedTotal()),
      numeric: true,
    },
  ];
  protected readonly models = computed(() => this.data()?.byModel ?? []);

  protected readonly costSeries: Series[] = [{ label: 'Reported cost', color: '--color-series' }];
  protected readonly callSeries: Series[] = [{ label: 'Calls', color: '--color-series' }];
  protected readonly tokenSeries: Series[] = [
    { label: 'Input and output tokens', color: '--color-series' },
  ];

  protected readonly modelColumns: Column<AiModelUsageModel>[] = [
    { heading: 'Provider', value: (m) => m.provider },
    { heading: 'Model', value: (m) => m.model },
    { heading: 'Calls', value: (m) => m.calls, numeric: true },
    { heading: 'Not succeeded', value: (m) => m.unsuccessful, numeric: true },
    {
      heading: 'Input tokens',
      value: (m) => m.inputTokens,
      text: (m) => formatCount(m.inputTokens),
      numeric: true,
    },
    {
      heading: 'Output tokens',
      value: (m) => m.outputTokens,
      text: (m) => formatCount(m.outputTokens),
      numeric: true,
    },
    {
      heading: 'Reported cost',
      value: (m) => m.reportedCostUsd,
      text: (m) => (m.callsWithCost === 0 ? 'Not reported' : formatUsd(m.reportedCostUsd)),
      numeric: true,
    },
    {
      heading: 'Per priced call',
      value: (m) => (m.callsWithCost ? m.reportedCostUsd / m.callsWithCost : 0),
      text: (m) =>
        m.callsWithCost ? formatUsd(m.reportedCostUsd / m.callsWithCost) : 'Not reported',
      numeric: true,
    },
    {
      heading: 'Average time',
      value: (m) => m.averageDurationMs,
      text: (m) => `${formatDecimal(m.averageDurationMs / 1000)} s`,
      numeric: true,
    },
  ];

  protected readonly count = formatCount;
  protected readonly compact = formatCompact;
  protected readonly bytes = formatBytes;
  protected readonly decimal = formatDecimal;
  protected readonly share = formatShare;
  protected readonly usd = formatUsd;
  protected readonly seconds = (ms: number): string => `${formatDecimal(ms / 1000)} s`;
}
