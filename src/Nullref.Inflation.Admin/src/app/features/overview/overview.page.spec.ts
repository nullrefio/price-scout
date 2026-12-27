import { HttpErrorResponse } from '@angular/common/http';
import { TestBed } from '@angular/core/testing';
import { ActivityModel } from '@app/api/models/activity-model';
import { SummaryModel } from '@app/api/models/summary-model';
import { StatisticsService } from '@app/api/services/statistics.service';
import { autoSpy, Spied } from '@app/shared/utilities/test.utilities';
import { RangeService } from '@core/range/range.service';
import { of, throwError } from 'rxjs';
import { OverviewPage } from './overview.page';

const metric = { total: 0, current: 0, previous: 0 };

function summary(users: number): SummaryModel {
  return {
    asOf: '2026-12-15T12:00:00Z',
    registrations: {
      total: users,
      blocked: 0,
      today: 0,
      yesterday: 0,
      last7Days: users,
      previous7Days: 0,
      last30Days: users,
      previous30Days: 0,
    },
    captures: metric,
    products: metric,
    observations: metric,
    stores: metric,
    userStores: metric,
    sessions: metric,
    activeContributors: 0,
    previousActiveContributors: 0,
    awaitingReview: 0,
    pending: 0,
  };
}

const activity: ActivityModel = { items: [] };

describe('OverviewPage', () => {
  let statistics: Spied<StatisticsService>;

  async function render() {
    const fixture = TestBed.createComponent(OverviewPage);
    await fixture.whenStable();
    return { fixture, page: fixture.nativeElement as HTMLElement };
  }

  beforeEach(() => {
    statistics = autoSpy(StatisticsService);
    statistics.apiV1StatisticsSummaryGet.mockReturnValue(of(summary(1234)));
    statistics.apiV1StatisticsActivityGet.mockReturnValue(of(activity));
    TestBed.configureTestingModule({
      providers: [{ provide: StatisticsService, useValue: statistics }],
    });
  });

  it('shows the figures for the last 30 days at first', async () => {
    const { page } = await render();

    expect(statistics.apiV1StatisticsSummaryGet).toHaveBeenCalledWith({ Days: 30 });
    expect(page.textContent).toContain('1,234');
    expect(page.textContent).not.toContain('No activity recorded yet');
  });

  it('asks again when the period changes', async () => {
    const { fixture } = await render();

    TestBed.inject(RangeService).days.set(undefined);
    await fixture.whenStable();

    expect(statistics.apiV1StatisticsActivityGet).toHaveBeenLastCalledWith({ Days: undefined });
  });

  it('says so when nothing has happened yet', async () => {
    statistics.apiV1StatisticsSummaryGet.mockReturnValue(of(summary(0)));

    const { page } = await render();

    expect(page.textContent).toContain('No activity recorded yet');
  });

  it('shows an error and no figures when the API fails', async () => {
    const failure = () => throwError(() => new HttpErrorResponse({ status: 500 }));
    statistics.apiV1StatisticsSummaryGet.mockImplementation(failure);
    statistics.apiV1StatisticsActivityGet.mockImplementation(failure);

    const { page } = await render();

    expect(page.querySelectorAll('[role="alert"]').length).toBe(2);
    expect(page.querySelector('app-stat-tile')).toBeNull();
    expect(page.querySelector('app-column-chart')).toBeNull();
  });
});
