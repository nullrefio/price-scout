import { Component, computed, inject, signal } from '@angular/core';
import { rxResource, toObservable, toSignal } from '@angular/core/rxjs-interop';
import { StatisticsService } from '@app/api/services/statistics.service';
import { toTrendGroups } from '@app/features/prices/trend-groups';
import { LoadState } from '@shared/components/load-state';
import { TrendChart } from '@shared/components/trend-chart';
import { formatCount } from '@shared/utilities/format';
import { debounceTime } from 'rxjs';

@Component({
  selector: 'app-prices-page',
  imports: [LoadState, TrendChart],
  templateUrl: './prices.page.html',
  styleUrl: './prices.page.scss',
})
export class PricesPage {
  private readonly statistics = inject(StatisticsService);

  protected readonly search = signal('');
  private readonly settled = toSignal(toObservable(this.search).pipe(debounceTime(300)), {
    initialValue: '',
  });
  private readonly picked = signal<string | null>(null);

  protected readonly products = rxResource({
    params: () => ({ Search: this.settled().trim() || undefined }),
    stream: ({ params }) => this.statistics.apiV1StatisticsProductGet(params),
  });

  protected readonly items = computed(() =>
    this.products.hasValue() ? this.products.value().items : [],
  );
  /** The picked product while it is still listed, otherwise the most observed one. */
  protected readonly selected = computed(
    () => this.items().find((p) => p.productId === this.picked()) ?? this.items()[0],
  );

  protected readonly trend = rxResource({
    params: () => {
      const productId = this.selected()?.productId;
      return productId ? { productId } : undefined;
    },
    stream: ({ params }) => this.statistics.apiV1StatisticsProductProductIdPriceTrendGet(params),
  });

  protected readonly groups = computed(() =>
    this.trend.hasValue() ? toTrendGroups(this.trend.value().items) : [],
  );

  protected readonly count = formatCount;

  protected pick(productId: string): void {
    this.picked.set(productId);
  }
}
