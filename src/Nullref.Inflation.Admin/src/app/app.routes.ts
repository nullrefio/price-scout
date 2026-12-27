import { Routes } from '@angular/router';
import { adminGuard } from '@core/auth/admin.guard';

export const routes: Routes = [
  {
    path: 'sign-in',
    title: 'Sign in · Price Scout admin',
    loadComponent: () => import('./features/sign-in/sign-in.page').then((m) => m.SignInPage),
  },
  {
    path: '',
    canActivate: [adminGuard],
    loadComponent: () => import('./core/layout/shell').then((m) => m.Shell),
    children: [
      {
        path: '',
        pathMatch: 'full',
        title: 'Overview · Price Scout admin',
        data: { ranged: true },
        loadComponent: () =>
          import('./features/overview/overview.page').then((m) => m.OverviewPage),
      },
      {
        path: 'sessions',
        title: 'Sessions · Price Scout admin',
        data: { ranged: true },
        loadComponent: () =>
          import('./features/sessions/sessions.page').then((m) => m.SessionsPage),
      },
      {
        path: 'captures',
        title: 'Captures · Price Scout admin',
        loadComponent: () =>
          import('./features/captures/captures.page').then((m) => m.CapturesPage),
      },
      {
        path: 'failures',
        title: 'Failures · Price Scout admin',
        loadComponent: () =>
          import('./features/failures/failures.page').then((m) => m.FailuresPage),
      },
      {
        path: 'messages',
        title: 'Messages · Price Scout admin',
        loadComponent: () =>
          import('./features/messages/messages.page').then((m) => m.MessagesPage),
      },
      {
        path: 'places',
        title: 'Places and people · Price Scout admin',
        data: { ranged: true },
        loadComponent: () => import('./features/places/places.page').then((m) => m.PlacesPage),
      },
      {
        path: 'pipeline',
        title: 'Pipeline · Price Scout admin',
        data: { ranged: true },
        loadComponent: () =>
          import('./features/pipeline/pipeline.page').then((m) => m.PipelinePage),
      },
      {
        path: 'ai',
        title: 'AI costs · Price Scout admin',
        data: { ranged: true },
        loadComponent: () => import('./features/ai/ai.page').then((m) => m.AiPage),
      },
      {
        path: 'catalog',
        title: 'Catalog · Price Scout admin',
        loadComponent: () => import('./features/catalog/catalog.page').then((m) => m.CatalogPage),
      },
      {
        path: 'prices',
        title: 'Prices · Price Scout admin',
        loadComponent: () => import('./features/prices/prices.page').then((m) => m.PricesPage),
      },
    ],
  },
  { path: '**', redirectTo: '' },
];
