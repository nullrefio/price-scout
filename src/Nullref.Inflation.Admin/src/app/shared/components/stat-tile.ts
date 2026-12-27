import { Component, input } from '@angular/core';
import { Change } from '@shared/utilities/format';

@Component({
  selector: 'app-stat-tile',
  template: `
    <div class="label">{{ label() }}</div>
    <div class="value">{{ value() }}</div>
    @if (change(); as moved) {
      <div class="change" [class]="moved.direction">
        <span aria-hidden="true">{{ arrows[moved.direction] }}</span>
        {{ moved.text }} <span class="against">{{ against() }}</span>
      </div>
    }
    @if (note()) {
      <div class="note">{{ note() }}</div>
    }
  `,
  host: { class: 'card' },
  styles: `
    :host {
      display: block;
    }

    .label,
    .note,
    .against {
      color: var(--color-text-secondary);
      font-size: 0.85rem;
    }

    .value {
      font-size: 1.8rem;
      font-weight: 600;
      line-height: 1.25;
    }

    .change {
      font-size: 0.85rem;
    }

    .up {
      color: var(--color-up);
    }

    .down {
      color: var(--color-down);
    }
  `,
})
export class StatTile {
  readonly label = input.required<string>();
  readonly value = input.required<string>();
  readonly change = input<Change | null>(null);
  readonly against = input('vs previous period');
  readonly note = input<string>();

  protected readonly arrows = { up: '▲', down: '▼', flat: '■' };
}
