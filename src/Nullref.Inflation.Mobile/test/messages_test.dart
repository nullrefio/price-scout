import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nullref_inflation/l10n/l10n.dart';
import 'package:nullref_inflation/models/support_message.dart';
import 'package:nullref_inflation/screens/messages_screen.dart';
import 'package:nullref_inflation/services/message_inbox.dart';
import 'package:provider/provider.dart';

import 'support/fakes.dart';

Map<String, dynamic> messageJson(
  String id, {
  bool fromAdmin = false,
  String body = 'hello',
  bool isRead = false,
}) => {
  'messageId': id,
  'fromAdmin': fromAdmin,
  'body': body,
  'sentAt': '2026-12-19T10:00:00',
  'isRead': isRead,
};

Widget _app(FakeServer server, MessageInbox inbox) => MultiProvider(
  providers: [
    Provider.value(value: server.api),
    ChangeNotifierProvider<MessageInbox>.value(value: inbox),
  ],
  child: const MaterialApp(
    localizationsDelegates: [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: MessagesScreen(),
  ),
);

void main() {
  test('a conversation is read from the server JSON', () {
    final list = SupportMessages.fromJson({
      'items': [messageJson('a'), messageJson('b', fromAdmin: true)],
      'unreadCount': 1,
    });
    expect(list.items.map((m) => m.fromAdmin), [false, true]);
    expect(list.unreadCount, 1);
    expect(list.items.first.sentAt.isUtc, isTrue);
  });

  testWidgets('opening shows the replies and marks them read', (t) async {
    final server = FakeServer((request) async {
      if (request.method == 'GET') {
        return jsonResponse({
          'items': [
            messageJson('a', body: 'The scanner misses it'),
            messageJson('b', fromAdmin: true, body: 'Try the torch'),
          ],
          'unreadCount': 1,
        });
      }
      return jsonResponse({}, 204);
    });
    final inbox = MessageInbox(server.api)..setUnread(1);
    await t.pumpWidget(_app(server, inbox));
    await t.pumpAndSettle();

    expect(find.text('The scanner misses it'), findsOneWidget);
    expect(find.text('Try the torch'), findsOneWidget);
    expect(
      server.requests.where((r) => r.url.path.endsWith('/message/read')),
      hasLength(1),
    );
    expect(inbox.unread, 0);
  });

  testWidgets('a message is sent and added to the conversation', (t) async {
    final server = FakeServer((request) async {
      if (request.method == 'GET') {
        return jsonResponse({'items': [], 'unreadCount': 0});
      }
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      return jsonResponse(messageJson('n', body: body['body'] as String), 201);
    });
    final inbox = MessageInbox(server.api);
    await t.pumpWidget(_app(server, inbox));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('messagesEmpty')), findsOneWidget);

    await t.enterText(find.byKey(const Key('messageText')), '  Hello there ');
    await t.tap(find.byKey(const Key('messageSend')));
    await t.pumpAndSettle();

    final post = server.requests.singleWhere((r) => r.method == 'POST');
    expect(jsonDecode(post.body), {'body': 'Hello there'});
    expect(find.text('Hello there'), findsOneWidget);
    expect(find.byKey(const Key('messagesEmpty')), findsNothing);
  });

  testWidgets('a refused message says so and keeps the text', (t) async {
    final server = FakeServer((request) async {
      if (request.method == 'GET') {
        return jsonResponse({'items': [], 'unreadCount': 0});
      }
      return jsonResponse({'errorMessage': 'Too many.'}, 429);
    });
    await t.pumpWidget(_app(server, MessageInbox(server.api)));
    await t.pumpAndSettle();

    await t.enterText(find.byKey(const Key('messageText')), 'Again');
    await t.tap(find.byKey(const Key('messageSend')));
    await t.pumpAndSettle();

    expect(find.byKey(const Key('messagesSendError')), findsOneWidget);
    expect(find.text('Again'), findsOneWidget);
  });

  testWidgets('the inbox asks at the start and once an hour, no oftener', (
    t,
  ) async {
    var asked = 0;
    final server = FakeServer((request) async {
      asked++;
      return jsonResponse({'items': [], 'unreadCount': 2});
    });
    final inbox = MessageInbox(server.api)..start();
    await t.pump();
    await t.pump(const Duration(minutes: 59));
    expect(asked, 1);
    await t.pump(const Duration(minutes: 2));
    expect(asked, 2);
    expect(inbox.unread, 2);
    inbox
        .dispose(); // Before the test ends: the pending-timer check runs ahead of tear-downs.
  });

  test('a failed check leaves the last count', () async {
    final server = FakeServer((request) async => jsonResponse({}, 500));
    final inbox = MessageInbox(server.api)..setUnread(3);
    await inbox.check();
    expect(inbox.unread, 3);
  });
}
