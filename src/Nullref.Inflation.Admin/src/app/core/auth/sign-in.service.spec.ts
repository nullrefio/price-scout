import { TestBed } from '@angular/core/testing';
import { AuthService } from '@app/api/services/auth.service';
import { autoSpy, Spied } from '@app/shared/utilities/test.utilities';
import { of } from 'rxjs';
import { SignInService, TOKEN_STORAGE_KEY } from './sign-in.service';

describe('SignInService', () => {
  let auth: Spied<AuthService>;

  function create(): SignInService {
    TestBed.configureTestingModule({ providers: [{ provide: AuthService, useValue: auth }] });
    return TestBed.inject(SignInService);
  }

  beforeEach(() => {
    sessionStorage.clear();
    auth = autoSpy(AuthService);
  });

  it('keeps the token for the tab after signing in, and drops it on sign out', () => {
    const expiresAt = new Date(Date.now() + 60_000).toISOString();
    auth.apiV1AuthTokenPost.mockReturnValue(of({ token: 'abc', expiresAt }));
    const service = create();

    service.signIn('a test password').subscribe();

    expect(auth.apiV1AuthTokenPost).toHaveBeenCalledWith({ body: { password: 'a test password' } });
    expect(service.token()).toBe('abc');
    expect(sessionStorage.getItem(TOKEN_STORAGE_KEY)).toContain('abc');

    service.signOut();
    expect(service.isSignedIn()).toBe(false);
    expect(sessionStorage.getItem(TOKEN_STORAGE_KEY)).toBeNull();
  });

  it('does not use a token that has run out', () => {
    sessionStorage.setItem(
      TOKEN_STORAGE_KEY,
      JSON.stringify({ token: 'old', expiresAt: '2020-01-01T00:00:00Z' }),
    );

    expect(create().token()).toBeNull();
  });

  it('ignores a stored value it cannot read', () => {
    sessionStorage.setItem(TOKEN_STORAGE_KEY, 'not json');

    expect(create().isSignedIn()).toBe(false);
  });
});
