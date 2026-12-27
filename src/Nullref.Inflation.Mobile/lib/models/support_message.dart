import '../utils/formatters.dart';

/// One message between this person and the administrator.
class SupportMessage {
  const SupportMessage({
    required this.id,
    required this.fromAdmin,
    required this.body,
    required this.sentAt,
    required this.isRead,
  });

  final String id;

  /// True for a reply; false for what this person wrote.
  final bool fromAdmin;
  final String body;
  final DateTime sentAt;
  final bool isRead;

  factory SupportMessage.fromJson(Map<String, dynamic> json) => SupportMessage(
    id: json['messageId'].toString(),
    fromAdmin: json['fromAdmin'] as bool,
    body: json['body'] as String,
    sentAt: parseApiDate(json['sentAt'] as String),
    isRead: json['isRead'] as bool,
  );
}

/// The conversation, oldest first, and how many replies are still unopened.
class SupportMessages {
  const SupportMessages({required this.items, required this.unreadCount});

  final List<SupportMessage> items;
  final int unreadCount;

  factory SupportMessages.fromJson(Map<String, dynamic> json) =>
      SupportMessages(
        items: (json['items'] as List)
            .map((e) => SupportMessage.fromJson(e as Map<String, dynamic>))
            .toList(),
        unreadCount: (json['unreadCount'] as num).toInt(),
      );
}
