import { TestBed } from '@angular/core/testing';
import {
  ActivatedRouteSnapshot,
  provideRouter,
  RouterStateSnapshot,
  UrlTree,
} from '@angular/router';
import { autoSpy, Spied } from '@app/shared/utilities/test.utilities';
import { adminGuard } from './admin.guard';
import { SignInService } from './sign-in.service';

describe('adminGuard', () => {
  let signIn: Spied<SignInService>;

  const run = () =>
    TestBed.runInInjectionContext(() =>
      adminGuard({} as ActivatedRouteSnapshot, {} as RouterStateSnapshot),
    );

  beforeEach(() => {
    signIn = autoSpy(SignInService);
    TestBed.configureTestingModule({
      providers: [provideRouter([]), { provide: SignInService, useValue: signIn }],
    });
  });

  it('lets a signed-in administrator through', () => {
    signIn.token.mockReturnValue('abc');
    expect(run()).toBe(true);
  });

  it('sends anyone else to sign-in', () => {
    signIn.token.mockReturnValue(null);
    expect(String(run() as UrlTree)).toBe('/sign-in');
  });
});
