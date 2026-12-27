import { provideHttpClient, withInterceptors } from '@angular/common/http';
import {
  ApplicationConfig,
  inject,
  provideAppInitializer,
  provideBrowserGlobalErrorListeners,
} from '@angular/core';
import { provideRouter, withComponentInputBinding } from '@angular/router';
import { ApiConfiguration } from '@app/api/api-configuration';
import { routes } from '@app/app.routes';
import { authInterceptor } from '@core/auth/auth.interceptor';
import { loadApiUrl } from '@core/config/runtime-config';

export const appConfig: ApplicationConfig = {
  providers: [
    provideBrowserGlobalErrorListeners(),
    provideRouter(routes, withComponentInputBinding()),
    // Empty in development: the API is reached through the same origin (proxy.conf.json).
    provideAppInitializer(async () => {
      const api = inject(ApiConfiguration);
      api.rootUrl = await loadApiUrl();
    }),
    provideHttpClient(withInterceptors([authInterceptor])),
  ],
};
