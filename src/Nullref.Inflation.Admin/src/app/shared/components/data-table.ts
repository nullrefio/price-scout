import { Component, computed, input, signal } from '@angular/core';
import { sortBy, SortValue } from '@shared/utilities/sort';

export interface Column<T> {
  heading: string;
  /** What the column sorts by. */
  value: (row: T) => SortValue;
  /** What the cell shows, when that differs from the sort value. */
  text?: (row: T) => string;
  numeric?: boolean;
}

@Component({
  selector: 'app-data-table',
  template: `
    <h2>{{ heading() }}</h2>
    @if (rows().length === 0) {
      <p class="empty">{{ emptyText() }}</p>
    } @else {
      <div class="table-scroll">
        <table>
          <thead>
            <tr>
              @for (column of columns(); track column.heading; let i = $index) {
                <th scope="col" [class.numeric]="column.numeric" [attr.aria-sort]="ariaSort(i)">
                  <button type="button" (click)="sort(i)">
                    {{ column.heading }}
                    <span aria-hidden="true">{{ arrow(i) }}</span>
                  </button>
                </th>
              }
            </tr>
          </thead>
          <tbody>
            @for (row of sorted(); track $index) {
              <tr>
                @for (column of columns(); track column.heading) {
                  <td [class.numeric]="column.numeric">{{ cell(column, row) }}</td>
                }
              </tr>
            }
          </tbody>
        </table>
      </div>
    }
  `,
  host: { class: 'card' },
  styles: `
    :host {
      display: block;
    }

    h2 {
      margin-bottom: 0.5rem;
    }

    button {
      background: none;
      border: 0;
      padding: 0;
      cursor: pointer;
      font-weight: 600;
      color: inherit;
    }
  `,
})
export class DataTable<T> {
  readonly heading = input.required<string>();
  readonly columns = input.required<Column<T>[]>();
  readonly rows = input.required<T[]>();
  readonly emptyText = input('Nothing in this period.');

  /** Null keeps the order the server sent, which is already the meaningful one. */
  private readonly order = signal<{ column: number; descending: boolean } | null>(null);

  protected readonly sorted = computed(() => {
    const order = this.order();
    return order
      ? sortBy(this.rows(), this.columns()[order.column].value, order.descending)
      : this.rows();
  });

  protected sort(column: number): void {
    this.order.update((current) => ({
      column,
      // Numbers start from the largest, text from A.
      descending:
        current?.column === column ? !current.descending : !!this.columns()[column].numeric,
    }));
  }

  protected ariaSort(column: number): 'ascending' | 'descending' | null {
    const order = this.order();
    if (order?.column !== column) {
      return null;
    }
    return order.descending ? 'descending' : 'ascending';
  }

  protected arrow(column: number): string {
    const sorted = this.ariaSort(column);
    return sorted === null ? '' : sorted === 'descending' ? '▼' : '▲';
  }

  protected cell(column: Column<T>, row: T): string {
    return column.text ? column.text(row) : String(column.value(row) ?? '—');
  }
}
