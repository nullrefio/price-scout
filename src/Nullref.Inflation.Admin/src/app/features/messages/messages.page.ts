import { Component, computed, DestroyRef, inject, signal } from '@angular/core';
import { rxResource, takeUntilDestroyed } from '@angular/core/rxjs-interop';
import { ConversationModel } from '@app/api/models/conversation-model';
import { MessageService } from '@app/api/services/message.service';
import { LoadState } from '@shared/components/load-state';
import { describeError } from '@shared/utilities/errors';
import { formatDateTime } from '@shared/utilities/format';

/** The inbox: people's messages from the app, and the replies. Times are UTC. */
@Component({
  selector: 'app-messages-page',
  imports: [LoadState],
  templateUrl: './messages.page.html',
  styleUrl: './messages.page.scss',
})
export class MessagesPage {
  private readonly messages = inject(MessageService);
  private readonly destroyRef = inject(DestroyRef);

  protected readonly conversations = rxResource({
    stream: () => this.messages.apiV1MessageGet(),
  });

  protected readonly rows = computed(() =>
    this.conversations.hasValue() ? this.conversations.value().items : [],
  );

  protected readonly selected = signal<string | null>(null);

  protected readonly thread = rxResource({
    params: () => {
      const contributorId = this.selected();
      return contributorId ? { contributorId } : undefined;
    },
    stream: ({ params }) => this.messages.apiV1MessageContributorIdGet(params),
  });

  protected readonly items = computed(() =>
    this.thread.hasValue() ? this.thread.value().items : [],
  );

  protected readonly reply = signal('');
  protected readonly busy = signal(false);
  protected readonly error = signal<string | null>(null);

  protected readonly time = formatDateTime;

  protected shortId(conversation: ConversationModel): string {
    return conversation.contributorId.slice(0, 8);
  }

  protected open(conversation: ConversationModel): void {
    this.selected.set(conversation.contributorId);
    this.reply.set('');
    this.error.set(null);
    if (conversation.unreadCount > 0) {
      this.messages
        .apiV1MessageContributorIdReadPost({ contributorId: conversation.contributorId })
        .pipe(takeUntilDestroyed(this.destroyRef))
        .subscribe({ next: () => this.conversations.reload() });
    }
  }

  protected send(event: Event): void {
    event.preventDefault();
    const contributorId = this.selected();
    const body = this.reply().trim();
    if (!contributorId || !body || this.busy()) {
      return;
    }
    this.busy.set(true);
    this.error.set(null);
    this.messages
      .apiV1MessageContributorIdPost({ contributorId, body: { body } })
      .pipe(takeUntilDestroyed(this.destroyRef))
      .subscribe({
        next: () => {
          this.busy.set(false);
          this.reply.set('');
          this.thread.reload();
          this.conversations.reload();
        },
        error: (error: unknown) => {
          this.busy.set(false);
          this.error.set(describeError(error));
        },
      });
  }
}
