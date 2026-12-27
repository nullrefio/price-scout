import { Component, computed, input } from '@angular/core';
import { formatCount, formatShare } from '@shared/utilities/format';

export interface StackPart {
  label: string;
  count: number;
  /** A CSS colour variable, "--color-good". */
  color: string;
}

/** One bar split into parts by share, with a legend giving each count. For "what share of the whole", which separate bars hide. */
@Component({
  selector: 'app-stack-bar',
  template: `
    <h2>{{ heading() }}</h2>
    @if (total() === 0) {
      <p class="empty">{{ emptyText() }}</p>
    } @else {
      <div class="bar" role="img" [attr.aria-label]="summary()">
        @for (part of parts(); track part.label) {
          @if (part.count > 0) {
            <span
              [style.flex-grow]="part.count"
              [style.background]="'var(' + part.color + ')'"
              [title]="part.label + ': ' + format(part.count)"
            ></span>
          }
        }
      </div>
      <ul>
        @for (part of parts(); track part.label) {
          <li>
            <span class="key" [style.background]="'var(' + part.color + ')'"></span>
            {{ part.label }}
            <strong>{{ format(part.count) }}</strong>
            <span class="share">{{ share(part.count) }}</span>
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

    .bar {
      display: flex;
      height: 22px;
      margin: 0.7rem 0;
      border-radius: 4px;
      overflow: hidden;
      gap: 2px;
    }

    .bar span {
      min-width: 3px;
    }

    ul {
      display: flex;
      flex-wrap: wrap;
      gap: 0.3rem 1.2rem;
      list-style: none;
      margin: 0;
      padding: 0;
      font-size: 0.9rem;
    }

    .key {
      display: inline-block;
      width: 0.7rem;
      height: 0.7rem;
      border-radius: 2px;
      margin-right: 0.3rem;
    }

    .share {
      color: var(--color-text-secondary);
    }
  `,
})
export class StackBar {
  readonly heading = input.required<string>();
  readonly parts = input.required<StackPart[]>();
  readonly emptyText = input('Nothing in this period.');

  protected readonly total = computed(() =>
    this.parts().reduce((sum, part) => sum + part.count, 0),
  );
  protected readonly summary = computed(() =>
    this.parts()
      .map((part) => `${part.label} ${this.share(part.count)}`)
      .join(', '),
  );
  protected readonly format = formatCount;

  protected share(count: number): string {
    return formatShare(count, this.total());
  }
}
