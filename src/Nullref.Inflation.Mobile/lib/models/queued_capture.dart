import '../utils/formatters.dart';
import 'capture.dart';
import 'store.dart';

enum QueueState {
  /// Waiting to upload, or waiting to be retried.
  waiting,

  /// The server refused it. It is kept until the user edits, retries or
  /// deletes it.
  failed,
}

/// A capture saved on the phone that the server has not confirmed.
class QueuedCapture {
  const QueuedCapture({
    required this.clientCaptureId,
    required this.store,
    required this.observedAt,
    required this.utcOffsetMinutes,
    required this.fields,
    this.photoFileName,
    this.state = QueueState.waiting,
    this.attempts = 0,
    this.lastError,
    this.nextAttemptAt,
  });

  final String clientCaptureId;
  final StoreRef store;
  final DateTime observedAt;
  final int utcOffsetMinutes;
  final CaptureFields fields;

  /// Relative to the queue directory, whose own path can change.
  final String? photoFileName;
  final QueueState state;
  final int attempts;
  final String? lastError;
  final DateTime? nextAttemptAt;

  QueuedCapture copyWith({
    StoreRef? store,
    CaptureFields? fields,
    QueueState? state,
    int? attempts,
    String? Function()? lastError,
    DateTime? Function()? nextAttemptAt,
  }) => QueuedCapture(
    clientCaptureId: clientCaptureId,
    store: store ?? this.store,
    observedAt: observedAt,
    utcOffsetMinutes: utcOffsetMinutes,
    fields: fields ?? this.fields,
    photoFileName: photoFileName,
    state: state ?? this.state,
    attempts: attempts ?? this.attempts,
    lastError: lastError == null ? this.lastError : lastError(),
    nextAttemptAt: nextAttemptAt == null ? this.nextAttemptAt : nextAttemptAt(),
  );

  factory QueuedCapture.fromJson(Map<String, dynamic> json) => QueuedCapture(
    clientCaptureId: json['clientCaptureId'] as String,
    store: StoreRef.fromJson(json['store'] as Map<String, dynamic>),
    observedAt: parseApiDate(json['observedAt'] as String),
    utcOffsetMinutes: json['utcOffsetMinutes'] as int,
    fields: CaptureFields.fromJson(json['fields'] as Map<String, dynamic>),
    photoFileName: json['photoFileName'] as String?,
    state: QueueState.values.byName(json['state'] as String),
    attempts: json['attempts'] as int,
    lastError: json['lastError'] as String?,
    nextAttemptAt: json['nextAttemptAt'] == null
        ? null
        : parseApiDate(json['nextAttemptAt'] as String),
  );

  Map<String, dynamic> toJson() => {
    'clientCaptureId': clientCaptureId,
    'store': store.toJson(),
    'observedAt': formatApiDate(observedAt),
    'utcOffsetMinutes': utcOffsetMinutes,
    'fields': fields.toFormFields(),
    'photoFileName': photoFileName,
    'state': state.name,
    'attempts': attempts,
    'lastError': lastError,
    'nextAttemptAt': nextAttemptAt == null
        ? null
        : formatApiDate(nextAttemptAt!),
  };
}
