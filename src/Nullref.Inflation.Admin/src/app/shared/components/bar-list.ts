import { Component, computed, input } from '@angular/core';
import { formatCount, formatShare } from '@shared/utilities/format';

export interface BarItem {
  label: string;
  count: number;
}

/** Counts by category as horizontal bars, each with its number. */
@Component({
  selector: 'app-bar-list',
  template: `
    <h2>{{ heading() }}</h2>
    @if (items().length === 0) {
      <p class="empty">{{ emptyText() }}</p>
    } @else {
      <ul>
        @for (item of items(); track item.label) {
          <li>
            <span class="label">{{ item.label }}</span>
            <span class="track" aria-hidden="true">
              <span class="bar" [style.width.%]="(item.count / max()) * 100"></span>
            </span>
            <span class="count"
              >{{ format(item.count) }}
              @if (showShare()) {
                <span class="share">{{ share(item.count) }}</span>
              }
            </span>
          </li>
        }
      </ul>
    }
  `,
  host: { class: 'card' },
  styles: `
    :host {
      display: block;
    }

    ul {
      list-style: none;
      margin: 0.6rem 0 0;
      padding: 0;
    }

    li {
      display: grid;
      grid-template-columns: minmax(6rem, 14rem) 1fr auto;
      align-items: center;
      gap: 0.6rem;
      padding: 0.18rem 0;
      font-size: 0.9rem;
    }

    .label {
      overflow-wrap: anywhere;
    }

    .track {
      display: block;
      height: 12px;
    }

    .bar {
      display: block;
      height: 100%;
      background: var(--color-series);
      border-radius: 0 4px 4px 0;
    }

    .count {
      font-variant-numeric: tabular-nums;
      text-align: right;
    }

    .share {
      display: inline-block;
      min-width: 3.2rem;
      color: var(--color-text-secondary);
    }
  `,
})
export class BarList {
  readonly heading = input.required<string>();
  readonly items = input.required<BarItem[]>();
  readonly emptyText = input('Nothing in this period.');
  /** Also show each count as a percentage of the list's total. */
  readonly showShare = input(false);

  protected readonly max = computed(() => Math.max(1, ...this.items().map((item) => item.count)));
  protected readonly total = computed(() =>
    this.items().reduce((sum, item) => sum + item.count, 0),
  );
  protected readonly format = formatCount;

  protected share(count: number): string {
    return formatShare(count, this.total());
  }
}
