import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/support_message.dart';
import '../services/api_client.dart';
import '../services/inflation_api.dart';
import '../services/message_inbox.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/state_views.dart';

/// Where the person writes to the administrator and reads the answers. The
/// conversation is read when the screen opens, on a pull, and after a send;
/// it is not polled.
class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  /// What one message may hold; the server refuses more.
  static const int maxLength = 2000;

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final TextEditingController _text = TextEditingController();
  final ScrollController _scroll = ScrollController();
  List<SupportMessage>? _items;
  String? _error;
  bool _sending = false;
  String? _sendError;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void dispose() {
    _text.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final api = context.read<InflationApi>();
    final inbox = context.read<MessageInbox>();
    try {
      final list = await api.messages();
      if (!mounted) return;
      setState(() {
        _items = list.items;
        _error = null;
      });
      _toEnd();
      if (list.unreadCount > 0) {
        try {
          await api.markMessagesRead();
        } on ApiException {
          // Shown again as new the next time; no harm.
          return;
        }
      }
      inbox.setUnread(0);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    }
  }

  void _toEnd() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (_scroll.hasClients) {
      _scroll.jumpTo(_scroll.position.maxScrollExtent);
    }
  });

  Future<void> _send() async {
    final body = _text.text.trim();
    if (body.isEmpty || _sending) return;
    final t = context.l10n;
    final api = context.read<InflationApi>();
    setState(() {
      _sending = true;
      _sendError = null;
    });
    try {
      final sent = await api.sendMessage(body);
      if (!mounted) return;
      _text.clear();
      setState(() {
        _items = [...?_items, sent];
        _sending = false;
      });
      _toEnd();
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _sending = false;
        _sendError = e.status == 429 ? t.messagesLimited : t.messagesSendFailed;
      });
    }
  }

  Widget _bubble(SupportMessage message) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final mine = !message.fromAdmin;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.82,
        ),
        child: Card(
          key: Key('message-${message.id}'),
          color: mine ? scheme.primaryContainer : scheme.surfaceContainerHigh,
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.space3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  mine ? context.l10n.messagesYou : 'Price Scout',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppTheme.space1),
                SelectableText(message.body),
                const SizedBox(height: AppTheme.space1),
                Text(
                  formatDateTime(context, message.sentAt),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _conversation() {
    final items = _items;
    if (_error != null && items == null) {
      return ErrorView(message: _error!, onRetry: () => unawaited(_load()));
    }
    if (items == null) return const LoadingView();
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppTheme.space3),
        children: [
          Text(
            context.l10n.messagesIntro,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppTheme.space3),
          if (items.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.space5),
                child: Text(
                  context.l10n.messagesEmpty,
                  key: const Key('messagesEmpty'),
                ),
              ),
            ),
          for (final message in items) _bubble(message),
        ],
      ),
    );
  }

  Widget _composer() => Padding(
    padding: const EdgeInsets.fromLTRB(
      AppTheme.space3,
      AppTheme.space2,
      AppTheme.space3,
      AppTheme.space3,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_sendError != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppTheme.space2),
            child: Text(
              _sendError!,
              key: const Key('messagesSendError'),
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: TextField(
                key: const Key('messageText'),
                controller: _text,
                minLines: 1,
                maxLines: 5,
                maxLength: MessagesScreen.maxLength,
                maxLengthEnforcement: MaxLengthEnforcement.enforced,
                keyboardType: TextInputType.multiline,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: context.l10n.messagesHint,
                  counterText: '',
                ),
              ),
            ),
            const SizedBox(width: AppTheme.space2),
            IconButton.filled(
              key: const Key('messageSend'),
              tooltip: context.l10n.messagesSend,
              icon: _sending
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.send),
              onPressed: _sending ? null : () => unawaited(_send()),
            ),
          ],
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.messagesTitle)),
    body: SafeArea(
      child: Column(
        children: [
          Expanded(child: _conversation()),
          _composer(),
        ],
      ),
    ),
  );
}
