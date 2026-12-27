import { Component, computed, inject } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { StatusCountsModel } from '@app/api/models/status-counts-model';
import { StatisticsService } from '@app/api/services/statistics.service';
import { RangeService } from '@core/range/range.service';
import { BarItem, BarList } from '@shared/components/bar-list';
import { LoadState } from '@shared/components/load-state';
import { StackBar, StackPart } from '@shared/components/stack-bar';
import { StatTile } from '@shared/components/stat-tile';
import { formatBytes, formatCount, formatShare } from '@shared/utilities/format';

@Component({
  selector: 'app-pipeline-page',
  imports: [BarList, LoadState, StackBar, StatTile],
  templateUrl: './pipeline.page.html',
})
export class PipelinePage {
  private readonly statistics = inject(StatisticsService);
  private readonly range = inject(RangeService);

  protected readonly pipeline = rxResource({
    params: () => ({ Days: this.range.days() }),
    stream: ({ params }) => this.statistics.apiV1StatisticsPipelineGet(params),
  });

  private readonly data = computed(() =>
    this.pipeline.hasValue() ? this.pipeline.value() : undefined,
  );

  protected readonly statusParts = computed<StackPart[]>(() => {
    const counts = this.data()?.inRange;
    return counts
      ? [
          { label: 'Accepted', count: counts.accepted, color: '--color-good' },
          { label: 'Needs review', count: counts.needsReview, color: '--color-warning' },
          { label: 'Failed', count: counts.rejected, color: '--color-critical' },
          { label: 'Pending', count: counts.pending, color: '--color-pending' },
        ]
      : [];
  });
  protected readonly uploadModes = computed(() => this.data()?.metadata.byUploadMode ?? []);
  protected readonly count = formatCount;
  protected readonly bytes = formatBytes;
  protected readonly share = formatShare;
  protected readonly inRange = computed(() => statusItems(this.data()?.inRange));
  protected readonly allTime = computed(() => statusItems(this.data()?.allTime));
  protected readonly reasons = computed(() => this.data()?.reviewReasons ?? []);
  protected readonly ages = computed<BarItem[]>(() => {
    const age = this.data()?.reviewAge;
    return age
      ? [
          { label: 'Under 1 day', count: age.underOneDay },
          { label: '1 to 7 days', count: age.oneToSevenDays },
          { label: '7 to 30 days', count: age.sevenToThirtyDays },
          { label: 'Over 30 days', count: age.overThirtyDays },
        ]
      : [];
  });
  protected readonly reading = computed<BarItem[]>(() => {
    const reading = this.data()?.reading;
    return reading
      ? [
          { label: 'Photo read by Claude', count: reading.readByClaude },
          { label: 'Photo not read', count: reading.photoNotRead },
          { label: 'Sent without a photo', count: reading.withoutPhoto },
          { label: 'With a shelf code', count: reading.withShelfCode },
          { label: 'With a product barcode', count: reading.withProductBarcode },
          { label: 'With both barcodes', count: reading.withBothBarcodes },
          { label: 'Needed a retry', count: reading.retried },
        ]
      : [];
  });
}

function statusItems(counts: StatusCountsModel | undefined): BarItem[] {
  return counts
    ? [
        { label: 'Accepted', count: counts.accepted },
        { label: 'Needs review', count: counts.needsReview },
        { label: 'Failed', count: counts.rejected },
        { label: 'Pending', count: counts.pending },
      ]
    : [];
}
