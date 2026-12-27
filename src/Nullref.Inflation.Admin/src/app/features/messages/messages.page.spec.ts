import { TestBed } from '@angular/core/testing';
import { MessageService } from '@app/api/services/message.service';
import { autoSpy, Spied } from '@app/shared/utilities/test.utilities';
import { of } from 'rxjs';
import { MessagesPage } from './messages.page';

describe('MessagesPage', () => {
  const contributorId = '0f8fad5b-d9cb-469f-a165-70867728950e';
  let messages: Spied<MessageService>;

  async function render() {
    const fixture = TestBed.createComponent(MessagesPage);
    await fixture.whenStable();
    return { fixture, page: fixture.nativeElement as HTMLElement };
  }

  beforeEach(() => {
    messages = autoSpy(MessageService);
    messages.apiV1MessageGet.mockReturnValue(
      of({
        items: [
          {
            contributorId,
            lastAt: '2026-12-19T10:00:00Z',
            lastBody: 'Where is my receipt?',
            messageCount: 1,
            unreadCount: 1,
            awaitingReply: true,
          },
        ],
      }),
    );
    messages.apiV1MessageContributorIdGet.mockReturnValue(
      of({
        items: [
          {
            messageId: 'm1',
            body: 'Where is my receipt?',
            fromAdmin: false,
            isRead: false,
            sentAt: '2026-12-19T10:00:00Z',
          },
        ],
      }),
    );
    messages.apiV1MessageContributorIdReadPost.mockReturnValue(of(undefined));
    messages.apiV1MessageContributorIdPost.mockReturnValue(of({}));
    TestBed.configureTestingModule({
      providers: [{ provide: MessageService, useValue: messages }],
    });
  });

  it('lists the conversations with what is new', async () => {
    const { page } = await render();

    expect(page.textContent).toContain('0f8fad5b');
    expect(page.textContent).toContain('1 new');
    expect(page.textContent).toContain('Where is my receipt?');
  });

  it('opens a conversation and marks it read', async () => {
    const { fixture, page } = await render();

    page.querySelector<HTMLButtonElement>('button.row')!.click();
    await fixture.whenStable();

    expect(messages.apiV1MessageContributorIdGet).toHaveBeenCalledWith({ contributorId });
    expect(messages.apiV1MessageContributorIdReadPost).toHaveBeenCalledWith({ contributorId });
    expect(page.querySelector('ol')!.textContent).toContain('Where is my receipt?');
  });

  it('sends a reply to the opened conversation', async () => {
    const { fixture, page } = await render();
    page.querySelector<HTMLButtonElement>('button.row')!.click();
    await fixture.whenStable();

    const field = page.querySelector<HTMLTextAreaElement>('textarea')!;
    field.value = '  It is in your email.  ';
    field.dispatchEvent(new Event('input'));
    page.querySelector('form')!.dispatchEvent(new Event('submit'));
    await fixture.whenStable();

    expect(messages.apiV1MessageContributorIdPost).toHaveBeenCalledWith({
      contributorId,
      body: { body: 'It is in your email.' },
    });
  });

  it('sends nothing for an empty reply', async () => {
    const { fixture, page } = await render();
    page.querySelector<HTMLButtonElement>('button.row')!.click();
    await fixture.whenStable();

    page.querySelector('form')!.dispatchEvent(new Event('submit'));
    await fixture.whenStable();

    expect(messages.apiV1MessageContributorIdPost).not.toHaveBeenCalled();
  });
});
