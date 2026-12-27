import { HttpErrorResponse } from '@angular/common/http';
import { Component, DestroyRef, inject, input, signal } from '@angular/core';
import { takeUntilDestroyed } from '@angular/core/rxjs-interop';
import { Router } from '@angular/router';
import { SignInService } from '@core/auth/sign-in.service';
import { describeError } from '@shared/utilities/errors';

@Component({
  selector: 'app-sign-in-page',
  templateUrl: './sign-in.page.html',
  styleUrl: './sign-in.page.scss',
})
export class SignInPage {
  private readonly signInService = inject(SignInService);
  private readonly router = inject(Router);
  private readonly destroyRef = inject(DestroyRef);

  /** Bound from the query string: why the administrator was sent here. */
  readonly reason = input<string>();

  protected readonly password = signal('');
  protected readonly busy = signal(false);
  protected readonly error = signal<string | null>(null);

  protected submit(event: Event): void {
    event.preventDefault();
    if (!this.password() || this.busy()) {
      return;
    }
    this.busy.set(true);
    this.error.set(null);
    this.signInService
      .signIn(this.password())
      .pipe(takeUntilDestroyed(this.destroyRef))
      .subscribe({
        next: () => void this.router.navigate(['/']),
        error: (error: unknown) => {
          this.busy.set(false);
          this.error.set(signInMessage(error));
        },
      });
  }
}

function signInMessage(error: unknown): string {
  if (error instanceof HttpErrorResponse && error.status === 401) {
    return 'That password was not accepted.';
  }
  if (error instanceof HttpErrorResponse && error.status === 429) {
    return 'Too many attempts. Wait a minute and try again.';
  }
  return describeError(error);
}
