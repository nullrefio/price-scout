import { HttpErrorResponse } from '@angular/common/http';
import { Component, computed, DestroyRef, effect, inject, signal } from '@angular/core';
import { rxResource, takeUntilDestroyed } from '@angular/core/rxjs-interop';
import { CaptureStatusConstants } from '@app/api/models/capture-status-constants';
import { FailureModel } from '@app/api/models/failure-model';
import { FailureService } from '@app/api/services/failure.service';
import { LoadState } from '@shared/components/load-state';
import { describeError } from '@shared/utilities/errors';
import { formatBytes, formatDateTime, NONE } from '@shared/utilities/format';

/**
 * Captures that went to review, with the reason the phone showed and the photo the server kept, so the reader's mistakes can be studied. A photo is fetched with the sign-in token and shown from memory: an image address cannot carry a token. Times are UTC.
 */
@Component({
  selector: 'app-failures-page',
  imports: [LoadState],
  templateUrl: './failures.page.html',
  styleUrl: './failures.page.scss',
})
export class FailuresPage {
  private readonly failures = inject(FailureService);
  private readonly destroyRef = inject(DestroyRef);

  protected readonly onlyWithPhoto = signal(false);
  protected readonly selected = signal<string | null>(null);

  protected readonly list = rxResource({ stream: () => this.failures.apiV1FailureGet() });

  protected readonly rows = computed(() => {
    const items = this.list.hasValue() ? (this.list.value().items ?? []) : [];
    return this.onlyWithPhoto() ? items.filter((x) => x.hasPhoto) : items;
  });

  protected readonly current = computed(
    () => this.rows().find((x) => x.captureId === this.selected()) ?? null,
  );

  protected readonly detail = rxResource({
    params: () => {
      const captureId = this.selected();
      return captureId ? { captureId } : undefined;
    },
    stream: ({ params }) => this.failures.apiV1FailureCaptureIdGet(params),
  });

  protected readonly photo = rxResource({
    params: () => {
      const failure = this.current();
      return failure?.hasPhoto ? { captureId: failure.captureId } : undefined;
    },
    stream: ({ params }) => this.failures.apiV1FailureCaptureIdPhotoGet$Jpeg(params),
  });

  /** The photo as an address the page can show; revoked when another one is opened. */
  protected readonly photoUrl = signal<string | null>(null);

  protected readonly busy = signal(false);
  protected readonly message = signal<string | null>(null);
  protected readonly error = signal<string | null>(null);

  protected readonly time = formatDateTime;
  protected readonly bytes = formatBytes;
  protected readonly none = NONE;

  constructor() {
    effect((onCleanup) => {
      const blob = this.photo.hasValue() ? this.photo.value() : null;
      if (!blob) {
        this.photoUrl.set(null);
        return;
      }
      const url = URL.createObjectURL(blob);
      this.photoUrl.set(url);
      onCleanup(() => URL.revokeObjectURL(url));
    });
  }

  protected shortId(failure: FailureModel): string {
    return failure.captureId.slice(0, 8);
  }

  protected canRetry(failure: FailureModel): boolean {
    return failure.hasPhoto && failure.status === CaptureStatusConstants.NeedsReview;
  }

  protected fileName(failure: FailureModel): string {
    return `capture-${failure.captureId.replaceAll('-', '')}.jpg`;
  }

  protected open(failure: FailureModel): void {
    this.selected.set(failure.captureId);
    this.message.set(null);
    this.error.set(null);
  }

  protected refresh(): void {
    this.list.reload();
    this.detail.reload();
  }

  protected retry(failure: FailureModel): void {
    if (this.busy()) {
      return;
    }
    this.busy.set(true);
    this.message.set(null);
    this.error.set(null);
    this.failures
      .apiV1FailureCaptureIdRetryPost({ captureId: failure.captureId })
      .pipe(takeUntilDestroyed(this.destroyRef))
      .subscribe({
        next: () => {
          this.busy.set(false);
          this.message.set(
            'Queued. The server reads the photo again within a few seconds; use Refresh to see the result.',
          );
          this.refresh();
        },
        error: (error: unknown) => {
          this.busy.set(false);
          // The API says why in plain words (for example that the photo is gone).
          const message =
            error instanceof HttpErrorResponse ? error.error?.errorMessage : undefined;
          this.error.set(typeof message === 'string' && message ? message : describeError(error));
        },
      });
  }
}
