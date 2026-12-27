import '../utils/formatters.dart';

/// One visit to a store: the scans made there without a long pause.
class ScanSession {
  const ScanSession({
    required this.scanSessionId,
    required this.storeName,
    required this.startedAt,
    required this.endedAt,
    required this.scanCount,
  });

  final String scanSessionId;
  final String storeName;
  final DateTime startedAt;
  final DateTime endedAt;
  final int scanCount;

  factory ScanSession.fromJson(Map<String, dynamic> json) => ScanSession(
    scanSessionId: json['scanSessionId'].toString(),
    storeName: json['storeName'] as String,
    startedAt: parseApiDate(json['startedAt'] as String),
    endedAt: parseApiDate(json['endedAt'] as String),
    scanCount: (json['scanCount'] as num).toInt(),
  );
}
