import { HttpErrorResponse } from '@angular/common/http';
import { TestBed } from '@angular/core/testing';
import { FailureService } from '@app/api/services/failure.service';
import { autoSpy, Spied } from '@app/shared/utilities/test.utilities';
import { of, throwError } from 'rxjs';
import { FailuresPage } from './failures.page';

describe('FailuresPage', () => {
  const captureId = '0f8fad5b-d9cb-469f-a165-70867728950e';
  let failures: Spied<FailureService>;

  async function render() {
    const fixture = TestBed.createComponent(FailuresPage);
    await fixture.whenStable();
    return { fixture, page: fixture.nativeElement as HTMLElement };
  }

  function failure(overrides: object = {}) {
    return {
      captureId,
      contributorId: '1a2b3c4d-0000-0000-0000-000000000000',
      receivedAt: '2026-12-21T04:00:00Z',
      status: 'NeedsReview',
      reasons: ['The photo could not be read, so enter the details.'],
      storeName: 'Rimi',
      city: 'Tallinn',
      countryCode: 'EE',
      attempts: 3,
      hasPhoto: true,
      photoBytes: 1500000,
      ...overrides,
    };
  }

  beforeEach(() => {
    URL.createObjectURL = vi.fn(() => 'blob:photo');
    URL.revokeObjectURL = vi.fn();
    failures = autoSpy(FailureService);
    failures.apiV1FailureGet.mockReturnValue(of({ items: [failure()] }));
    failures.apiV1FailureCaptureIdGet.mockReturnValue(
      of({
        failure: failure(),
        extractionJson: '{ "NameRaw": "MILK" }',
        currentReasons: ['The photo could not be read, so enter the details.'],
        detectedBarcodes: ['4740000000000 (ean13)'],
        calls: [],
      }),
    );
    failures.apiV1FailureCaptureIdPhotoGet$Jpeg.mockReturnValue(
      of(new Blob(['x'], { type: 'image/jpeg' })),
    );
    failures.apiV1FailureCaptureIdRetryPost.mockReturnValue(of(undefined));
    TestBed.configureTestingModule({
      providers: [{ provide: FailureService, useValue: failures }],
    });
  });

  it('lists the failures with the reason the phone showed', async () => {
    const { page } = await render();

    expect(page.textContent).toContain('0f8fad5b');
    expect(page.textContent).toContain('The photo could not be read');
  });

  it('opens a failure: fetches the photo with the token and offers it as a download', async () => {
    const { fixture, page } = await render();

    page.querySelector<HTMLButtonElement>('button.row')!.click();
    await fixture.whenStable();
    fixture.detectChanges();
    await fixture.whenStable();

    expect(failures.apiV1FailureCaptureIdPhotoGet$Jpeg).toHaveBeenCalledWith({ captureId });
    expect(page.querySelector<HTMLImageElement>('img.photo')!.getAttribute('src')).toBe(
      'blob:photo',
    );
    const link = page.querySelector<HTMLAnchorElement>('a[download]')!;
    expect(link.getAttribute('download')).toBe('capture-0f8fad5bd9cb469fa16570867728950e.jpg');
    expect(page.textContent).toContain('MILK');
  });

  it('asks for the capture to be read again', async () => {
    const { fixture, page } = await render();
    page.querySelector<HTMLButtonElement>('button.row')!.click();
    await fixture.whenStable();
    fixture.detectChanges();

    const read = [...page.querySelectorAll<HTMLButtonElement>('button')].find((b) =>
      b.textContent?.includes('Read again'),
    )!;
    read.click();
    await fixture.whenStable();

    expect(failures.apiV1FailureCaptureIdRetryPost).toHaveBeenCalledWith({ captureId });
    expect(page.textContent).toContain('Queued.');
  });

  it('says why the server refused', async () => {
    failures.apiV1FailureCaptureIdRetryPost.mockReturnValue(
      throwError(
        () =>
          new HttpErrorResponse({
            status: 409,
            error: {
              errorMessage:
                'The photo is no longer on the server, so there is nothing to read again.',
            },
          }),
      ),
    );
    const { fixture, page } = await render();
    page.querySelector<HTMLButtonElement>('button.row')!.click();
    await fixture.whenStable();
    fixture.detectChanges();

    [...page.querySelectorAll<HTMLButtonElement>('button')]
      .find((b) => b.textContent?.includes('Read again'))!
      .click();
    await fixture.whenStable();

    expect(page.querySelector('[role=alert]')!.textContent).toContain('no longer on the server');
  });

  it('offers no retry once the photo is gone', async () => {
    failures.apiV1FailureGet.mockReturnValue(of({ items: [failure({ hasPhoto: false })] }));
    const { fixture, page } = await render();
    page.querySelector<HTMLButtonElement>('button.row')!.click();
    await fixture.whenStable();
    fixture.detectChanges();

    const read = [...page.querySelectorAll<HTMLButtonElement>('button')].find((b) =>
      b.textContent?.includes('Read again'),
    )!;
    expect(read.disabled).toBe(true);
    expect(page.textContent).toContain('no longer on the server');
  });
});
