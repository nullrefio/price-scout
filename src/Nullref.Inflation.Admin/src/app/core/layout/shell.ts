import { Component, inject } from '@angular/core';
import { toSignal } from '@angular/core/rxjs-interop';
import { NavigationEnd, Router, RouterLink, RouterLinkActive, RouterOutlet } from '@angular/router';
import { SignInService } from '@core/auth/sign-in.service';
import { RANGE_OPTIONS, RangeService } from '@core/range/range.service';
import { ThemeService } from '@core/theme/theme.service';
import { filter, map } from 'rxjs';

@Component({
  selector: 'app-shell',
  imports: [RouterLink, RouterLinkActive, RouterOutlet],
  templateUrl: './shell.html',
  styleUrl: './shell.scss',
})
export class Shell {
  private readonly router = inject(Router);
  private readonly signInService = inject(SignInService);
  protected readonly range = inject(RangeService);
  protected readonly theme = inject(ThemeService);

  protected readonly ranges = RANGE_OPTIONS;
  protected readonly links = [
    { path: '/', label: 'Overview' },
    { path: '/sessions', label: 'Sessions' },
    { path: '/captures', label: 'Captures' },
    { path: '/failures', label: 'Failures' },
    { path: '/messages', label: 'Messages' },
    { path: '/places', label: 'Places and people' },
    { path: '/pipeline', label: 'Pipeline' },
    { path: '/ai', label: 'AI costs' },
    { path: '/catalog', label: 'Catalog' },
    { path: '/prices', label: 'Prices' },
  ];

  /** Whether the open page follows the period choice. */
  protected readonly ranged = toSignal(
    this.router.events.pipe(
      filter((event) => event instanceof NavigationEnd),
      map(() => this.isRanged()),
    ),
    { initialValue: this.isRanged() },
  );

  protected signOut(): void {
    this.signInService.signOut();
    void this.router.navigate(['/sign-in']);
  }

  private isRanged(): boolean {
    let route = this.router.routerState.snapshot.root;
    while (route.firstChild) {
      route = route.firstChild;
    }
    return route.data['ranged'] === true;
  }
}
