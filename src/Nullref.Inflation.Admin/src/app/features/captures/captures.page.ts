import { Component, computed, inject } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { RecentCaptureModel } from '@app/api/models/recent-capture-model';
import { StatisticsService } from '@app/api/services/statistics.service';
import { Column, DataTable } from '@shared/components/data-table';
import { LoadState } from '@shared/components/load-state';
import { StatTile } from '@shared/components/stat-tile';
import {
  formatBytes,
  formatCount,
  formatDateTime,
  formatUsd,
  NONE,
  parseApiTime,
} from '@shared/utilities/format';

const text = (value: string | null | undefined): string => value || NONE;

@Component({
  selector: 'app-captures-page',
  imports: [DataTable, LoadState, StatTile],
  templateUrl: './captures.page.html',
})
export class CapturesPage {
  private readonly statistics = inject(StatisticsService);

  protected readonly captures = rxResource({
    stream: () => this.statistics.apiV1StatisticsCapturesGet(),
  });

  protected readonly rows = computed(() =>
    this.captures.hasValue() ? (this.captures.value().items ?? []) : [],
  );

  protected readonly columns: Column<RecentCaptureModel>[] = [
    {
      heading: 'Received (UTC)',
      value: (c) => parseApiTime(c.receivedAt),
      text: (c) => formatDateTime(c.receivedAt),
    },
    {
      heading: 'User',
      value: (c) => c.contributorId,
      text: (c) => c.contributorId.slice(0, 8) + (c.isBlocked ? ' (blocked)' : ''),
    },
    {
      heading: 'Store',
      value: (c) => c.storeName,
      text: (c) => `${c.storeName}, ${c.city} ${c.countryCode}`,
    },
    { heading: 'Status', value: (c) => c.status },
    { heading: 'Mode', value: (c) => c.uploadMode ?? '', text: (c) => text(c.uploadMode) },
    {
      heading: 'Photo',
      value: (c) => (c.hasPhoto ? 1 : 0),
      text: (c) => (c.hasPhoto ? 'Yes' : '—'),
    },
    {
      heading: 'Uploaded',
      value: (c) => c.uploadedBytes ?? -1,
      text: (c) => formatBytes(c.uploadedBytes),
      numeric: true,
    },
    {
      heading: 'Stored',
      value: (c) => c.storedBytes ?? -1,
      text: (c) => formatBytes(c.storedBytes),
      numeric: true,
    },
    {
      heading: 'Sent to model',
      value: (c) => c.imageBytes ?? -1,
      text: (c) => formatBytes(c.imageBytes),
      numeric: true,
    },
    {
      heading: 'Resolution',
      value: (c) => (c.imageWidth ?? 0) * (c.imageHeight ?? 0),
      text: (c) => (c.imageWidth && c.imageHeight ? `${c.imageWidth}×${c.imageHeight}` : NONE),
      numeric: true,
    },
    {
      heading: 'Tags found',
      value: (c) => c.detectedBarcodes + c.printedBarcodes + c.shelfCodes,
      text: (c) =>
        `${c.detectedBarcodes} scanned, ${c.printedBarcodes} printed, ${c.shelfCodes} shop codes`,
      numeric: true,
    },
    {
      heading: 'Shelf code',
      value: (c) => c.scannedBarcode ?? '',
      text: (c) => text(c.scannedBarcode),
    },
    {
      heading: 'Product code',
      value: (c) => c.productGtin ?? '',
      text: (c) => text(c.productGtin),
    },
    { heading: 'Product', value: (c) => c.productName ?? '', text: (c) => text(c.productName) },
    {
      heading: 'Price',
      value: (c) => c.price ?? -1,
      text: (c) => (c.price == null ? NONE : `${c.price} ${c.currencyCode ?? ''}`.trim()),
      numeric: true,
    },
    { heading: 'AI model', value: (c) => c.aiModel ?? '', text: (c) => text(c.aiModel) },
    { heading: 'AI result', value: (c) => c.aiOutcome ?? '', text: (c) => text(c.aiOutcome) },
    {
      heading: 'AI calls',
      value: (c) => c.aiCalls,
      numeric: true,
    },
    {
      heading: 'AI cost',
      value: (c) => c.reportedCostUsd ?? -1,
      text: (c) => (c.reportedCostUsd == null ? 'Not reported' : formatUsd(c.reportedCostUsd)),
      numeric: true,
    },
    {
      heading: 'Tokens in/out',
      value: (c) => (c.inputTokens ?? 0) + (c.outputTokens ?? 0),
      text: (c) =>
        c.inputTokens == null
          ? NONE
          : `${formatCount(c.inputTokens)} / ${formatCount(c.outputTokens)}`,
      numeric: true,
    },
    {
      heading: 'AI time',
      value: (c) => c.aiDurationMs ?? -1,
      text: (c) => (c.aiDurationMs == null ? NONE : `${(c.aiDurationMs / 1000).toFixed(1)} s`),
      numeric: true,
    },
    { heading: 'Attempts', value: (c) => c.attempts, numeric: true },
  ];

  protected readonly count = formatCount;
  protected readonly bytes = formatBytes;
  protected readonly usd = formatUsd;
}
