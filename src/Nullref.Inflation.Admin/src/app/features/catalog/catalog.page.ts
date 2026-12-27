import { Component, computed, inject } from '@angular/core';
import { rxResource } from '@angular/core/rxjs-interop';
import { StatisticsService } from '@app/api/services/statistics.service';
import { BarList } from '@shared/components/bar-list';
import { LoadState } from '@shared/components/load-state';
import { StatTile } from '@shared/components/stat-tile';
import { formatCount, formatShare } from '@shared/utilities/format';

@Component({
  selector: 'app-catalog-page',
  imports: [BarList, LoadState, StatTile],
  templateUrl: './catalog.page.html',
})
export class CatalogPage {
  private readonly statistics = inject(StatisticsService);

  protected readonly catalog = rxResource({
    stream: () => this.statistics.apiV1StatisticsCatalogGet(),
  });

  private readonly data = computed(() =>
    this.catalog.hasValue() ? this.catalog.value() : undefined,
  );
  protected readonly byUnit = computed(() => this.data()?.products.byUnit ?? []);
  protected readonly bySource = computed(() => this.data()?.stores.bySource ?? []);
  protected readonly byLanguage = computed(() => this.data()?.products.byNameLanguage ?? []);
  protected readonly bridgesBySource = computed(
    () => this.data()?.codeLookup.bridgesBySource ?? [],
  );
  protected readonly byCountry = computed(() => this.data()?.stores.byCountry ?? []);

  protected readonly count = formatCount;
  protected readonly share = formatShare;
}
