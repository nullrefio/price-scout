import { HttpErrorResponse } from '@angular/common/http';

/** A plain sentence for a failed request. */
export function describeError(error: unknown): string {
  if (error instanceof HttpErrorResponse) {
    // The dev server's proxy answers 500 or 504 when the API is not running.
    if (error.status === 0 || error.status >= 500) {
      return `The admin API did not answer (status ${error.status}). Check that it is running.`;
    }
    return `The admin API refused the request (status ${error.status}).`;
  }
  return 'Something went wrong while loading.';
}
