import { Component, computed, input, signal } from '@angular/core';
import { niceMax } from '@shared/utilities/chart';

export interface TrendPoint {
  label: string;
  value: number;
  text: string;
  note: string;
  observations: string;
  /** The median pack size that month, so a shrinking pack shows. */
  packSize?: string;
}

/** One series over months, on its own axis. */
@Component({
  selector: 'app-trend-chart',
  templateUrl: './trend-chart.html',
  styleUrl: './trend-chart.scss',
  host: { class: 'card' },
})
export class TrendChart {
  readonly heading = input.required<string>();
  readonly points = input.required<TrendPoint[]>();

  protected readonly active = signal<number | null>(null);
  protected readonly max = computed(() =>
    niceMax(Math.max(0, ...this.points().map((p) => p.value))),
  );
  /** Positions in percent of the plot. The axis starts at zero. */
  protected readonly placed = computed(() => {
    const points = this.points();
    return points.map((point, i) => ({
      ...point,
      x: points.length === 1 ? 50 : (i / (points.length - 1)) * 100,
      y: 100 - (point.value / this.max()) * 100,
    }));
  });
  protected readonly line = computed(() =>
    this.placed()
      .map((p) => `${p.x},${p.y}`)
      .join(' '),
  );
  protected readonly readout = computed(() => {
    const points = this.points();
    const point = points[this.active() ?? points.length - 1];
    return point ? `${point.label}: ${point.text} · ${point.note}` : '';
  });
}
