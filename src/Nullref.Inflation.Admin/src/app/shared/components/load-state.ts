import { Component, computed, input, output } from '@angular/core';
import { describeError } from '@shared/utilities/errors';

/** What stands where data would be, while it loads or after it failed. It never shows figures. */
@Component({
  selector: 'app-load-state',
  template: `
    @if (error()) {
      <div class="notice error" role="alert">
        <span>{{ message() }}</span>
        <button type="button" class="btn" (click)="retry.emit()">Try again</button>
      </div>
    } @else {
      <p class="empty" role="status">Loading…</p>
    }
  `,
  styles: `
    .error {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      gap: 0.75rem;
      border-left-color: var(--color-critical);
    }
  `,
})
export class LoadState {
  readonly error = input<unknown>(undefined);
  readonly retry = output<void>();

  protected readonly message = computed(() => describeError(this.error()));
}
