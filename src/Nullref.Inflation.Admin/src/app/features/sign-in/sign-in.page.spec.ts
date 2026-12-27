import { HttpErrorResponse } from '@angular/common/http';
import { TestBed } from '@angular/core/testing';
import { Router } from '@angular/router';
import { SignInService } from '@core/auth/sign-in.service';
import { autoSpy, Spied } from '@app/shared/utilities/test.utilities';
import { of, throwError } from 'rxjs';
import { SignInPage } from './sign-in.page';

describe('SignInPage', () => {
  let signIn: Spied<SignInService>;
  let router: Spied<Router>;

  async function submit(password: string) {
    const fixture = TestBed.createComponent(SignInPage);
    await fixture.whenStable();
    const page = fixture.nativeElement as HTMLElement;
    const input = page.querySelector('input')!;
    input.value = password;
    input.dispatchEvent(new Event('input'));
    page.querySelector('form')!.dispatchEvent(new Event('submit'));
    await fixture.whenStable();
    return page;
  }

  beforeEach(() => {
    signIn = autoSpy(SignInService);
    router = autoSpy(Router);
    TestBed.configureTestingModule({
      providers: [
        { provide: SignInService, useValue: signIn },
        { provide: Router, useValue: router },
      ],
    });
  });

  it('goes to the dashboard after signing in', async () => {
    signIn.signIn.mockReturnValue(of(undefined));

    await submit('a test password');

    expect(signIn.signIn).toHaveBeenCalledWith('a test password');
    expect(router.navigate).toHaveBeenCalledWith(['/']);
  });

  it.each([
    [401, 'not accepted'],
    [429, 'Too many attempts'],
    [500, 'did not answer'],
  ])('says what went wrong on %i', async (status, message) => {
    signIn.signIn.mockReturnValue(throwError(() => new HttpErrorResponse({ status })));

    const page = await submit('wrong');

    expect(page.querySelector('[role="alert"]')!.textContent).toContain(message);
    expect(router.navigate).not.toHaveBeenCalled();
  });

  it('sends nothing without a password', async () => {
    await submit('');

    expect(signIn.signIn).not.toHaveBeenCalled();
  });
});
