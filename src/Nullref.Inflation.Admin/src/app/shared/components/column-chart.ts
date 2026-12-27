import { Component, computed, input, signal } from '@angular/core';
import { Bucket, bucketSize, DayValues, niceMax, toBuckets } from '@shared/utilities/chart';
import { formatCount, formatDate } from '@shared/utilities/format';

export interface Series {
  label: string;
  /** A CSS colour variable, "--color-series". */
  color: string;
}

/** Daily counts as columns, stacked when there is more than one series. */
@Component({
  selector: 'app-column-chart',
  templateUrl: './column-chart.html',
  styleUrl: './column-chart.scss',
  host: { class: 'card' },
})
export class ColumnChart {
  readonly heading = input.required<string>();
  readonly series = input.required<Series[]>();
  readonly rows = input.required<DayValues[]>();
  /** How a value is written; whole numbers by default. */
  readonly valueFormat = input<(value: number) => string>(formatCount);

  protected readonly showTable = signal(false);
  protected readonly active = signal<number | null>(null);

  protected readonly buckets = computed(() => toBuckets(this.rows()));
  protected readonly unit = computed(() => bucketSize(this.rows().length));
  protected readonly total = computed(() =>
    this.buckets().reduce((sum, bucket) => sum + sumOf(bucket), 0),
  );
  protected readonly max = computed(() => niceMax(Math.max(0, ...this.buckets().map(sumOf))));
  protected readonly ticks = computed(() => [this.max(), this.max() / 2, 0]);
  protected readonly readout = computed(() => {
    const index = this.active();
    const bucket = index === null ? undefined : this.buckets()[index];
    return bucket
      ? `${this.period(bucket)}: ${this.describe(bucket)}`
      : `Total ${this.format(this.total())}`;
  });

  protected readonly date = formatDate;

  protected format(value: number): string {
    return this.valueFormat()(value);
  }

  protected height(value: number): number {
    return (value / this.max()) * 100;
  }

  protected period(bucket: Bucket): string {
    return bucket.date === bucket.end
      ? formatDate(bucket.date)
      : `${formatDate(bucket.date)} to ${formatDate(bucket.end)}`;
  }

  protected move(event: KeyboardEvent): void {
    const step = event.key === 'ArrowLeft' ? -1 : event.key === 'ArrowRight' ? 1 : 0;
    if (!step) {
      return;
    }
    event.preventDefault();
    const last = this.buckets().length - 1;
    const from = this.active() ?? (step < 0 ? last + 1 : -1);
    this.active.set(Math.min(last, Math.max(0, from + step)));
  }

  private describe(bucket: Bucket): string {
    const series = this.series();
    return series.length === 1
      ? this.format(bucket.values[0])
      : series.map((s, i) => `${s.label} ${this.format(bucket.values[i])}`).join(', ');
  }
}

function sumOf(bucket: Bucket): number {
  return bucket.values.reduce((sum, value) => sum + value, 0);
}
