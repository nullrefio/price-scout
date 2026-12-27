import { HttpClient, provideHttpClient, withInterceptors } from '@angular/common/http';
import { HttpTestingController, provideHttpClientTesting } from '@angular/common/http/testing';
import { TestBed } from '@angular/core/testing';
import { Router } from '@angular/router';
import { AuthService } from '@app/api/services/auth.service';
import { autoSpy, Spied } from '@app/shared/utilities/test.utilities';
import { authInterceptor } from './auth.interceptor';
import { SignInService } from './sign-in.service';

describe('authInterceptor', () => {
  let signIn: Spied<SignInService>;
  let router: Spied<Router>;
  let http: HttpClient;
  let backend: HttpTestingController;

  beforeEach(() => {
    signIn = autoSpy(SignInService);
    router = autoSpy(Router);
    TestBed.configureTestingModule({
      providers: [
        provideHttpClient(withInterceptors([authInterceptor])),
        provideHttpClientTesting(),
        { provide: SignInService, useValue: signIn },
        { provide: Router, useValue: router },
      ],
    });
    http = TestBed.inject(HttpClient);
    backend = TestBed.inject(HttpTestingController);
  });

  afterEach(() => backend.verify());

  it('sends the token', () => {
    signIn.token.mockReturnValue('abc');

    http.get('/api/v1/statistics/summary').subscribe();

    const sent = backend.expectOne('/api/v1/statistics/summary');
    expect(sent.request.headers.get('Authorization')).toBe('Bearer abc');
    sent.flush({});
  });

  it.each([401, 403])('signs out and goes to sign-in on %i', (status) => {
    signIn.token.mockReturnValue('abc');

    http.get('/api/v1/statistics/summary').subscribe({ error: () => undefined });
    backend.expectOne('/api/v1/statistics/summary').flush('', { status, statusText: 'No' });

    expect(signIn.signOut).toHaveBeenCalled();
    expect(router.navigate).toHaveBeenCalledWith(['/sign-in'], {
      queryParams: { reason: 'expired' },
    });
  });

  it('leaves a wrong password to the sign-in page', () => {
    http.post(AuthService.ApiV1AuthTokenPostPath, {}).subscribe({ error: () => undefined });
    backend
      .expectOne(AuthService.ApiV1AuthTokenPostPath)
      .flush('', { status: 401, statusText: 'No' });

    expect(signIn.signOut).not.toHaveBeenCalled();
    expect(router.navigate).not.toHaveBeenCalled();
  });
});
