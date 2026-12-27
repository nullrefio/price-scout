import { inject } from '@angular/core';
import { CanActivateFn, Router } from '@angular/router';
import { SignInService } from '@core/auth/sign-in.service';

export const adminGuard: CanActivateFn = () =>
  inject(SignInService).token() !== null || inject(Router).createUrlTree(['/sign-in']);
