import { computed, inject, Injectable, signal } from '@angular/core';
import { AdminTokenModel } from '@app/api/models/admin-token-model';
import { AuthService } from '@app/api/services/auth.service';
import { map, Observable } from 'rxjs';
import { parseApiTime } from '@shared/utilities/format';

export const TOKEN_STORAGE_KEY = 'inflation.admin.token';

/** The one source of the administrator's sign-in. The token lives for the browser tab only. */
@Injectable({ providedIn: 'root' })
export class SignInService {
  private readonly auth = inject(AuthService);
  private readonly stored = signal<AdminTokenModel | null>(readStored());

  readonly isSignedIn = computed(() => this.stored() !== null);

  signIn(password: string): Observable<void> {
    return this.auth.apiV1AuthTokenPost({ body: { password } }).pipe(
      map((token) => {
        sessionStorage.setItem(TOKEN_STORAGE_KEY, JSON.stringify(token));
        this.stored.set(token);
      }),
    );
  }

  signOut(): void {
    sessionStorage.removeItem(TOKEN_STORAGE_KEY);
    this.stored.set(null);
  }

  /** The bearer token, or null when there is none or it has run out. */
  token(): string | null {
    const current = this.stored();
    if (current && isExpired(current)) {
      this.signOut();
      return null;
    }
    return current?.token ?? null;
  }
}

function isExpired(token: AdminTokenModel): boolean {
  return parseApiTime(token.expiresAt) <= Date.now();
}

function readStored(): AdminTokenModel | null {
  const raw = sessionStorage.getItem(TOKEN_STORAGE_KEY);
  if (!raw) {
    return null;
  }
  try {
    const token = JSON.parse(raw) as AdminTokenModel;
    return token.token && !isExpired(token) ? token : null;
  } catch {
    return null;
  }
}
