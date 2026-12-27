import { HttpErrorResponse, HttpInterceptorFn } from '@angular/common/http';
import { inject } from '@angular/core';
import { AuthService } from '@app/api/services/auth.service';
import { SignInService } from '@core/auth/sign-in.service';
import { Router } from '@angular/router';
import { catchError, throwError } from 'rxjs';

/** The one place that sends the token and that handles 401 and 403. */
export const authInterceptor: HttpInterceptorFn = (request, next) => {
  // A wrong password is also a 401. The sign-in page reports it, so it is left alone here.
  if (request.url.endsWith(AuthService.ApiV1AuthTokenPostPath)) {
    return next(request);
  }

  const signIn = inject(SignInService);
  const router = inject(Router);
  const token = signIn.token();
  const sent = token
    ? request.clone({ setHeaders: { Authorization: `Bearer ${token}` } })
    : request;

  return next(sent).pipe(
    catchError((error: unknown) => {
      if (error instanceof HttpErrorResponse && (error.status === 401 || error.status === 403)) {
        signIn.signOut();
        void router.navigate(['/sign-in'], { queryParams: { reason: 'expired' } });
      }
      return throwError(() => error);
    }),
  );
};
