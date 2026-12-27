/// A shop code and the UPC it stands for, as the phone keeps it. The table is
/// part of the product catalog's database and is filled by the same sync.
library;

class CodeBridge {
  const CodeBridge({
    required this.scopeKey,
    required this.code,
    required this.fetchedAt,
    this.gtin,
    this.pending,
  });

  /// A code the shop's page gave no UPC for is asked about again after this.
  static const Duration retryNotFound = Duration(days: 30);

  final String scopeKey;
  final String code;

  /// Null when the page gave none.
  final String? gtin;

  /// UTC.
  final DateTime fetchedAt;

  /// The body of `POST capture/code-bridge` while the server has not had it.
  final Map<String, dynamic>? pending;

  /// Whether the shop's page need not be fetched at [now].
  bool isKnown(DateTime now) =>
      gtin != null || now.toUtc().difference(fetchedAt) < retryNotFound;

  factory CodeBridge.fromJson(Map<String, dynamic> json) => CodeBridge(
    scopeKey: json['scopeKey'] as String,
    code: json['code'] as String,
    gtin: json['gtin'] as String?,
    fetchedAt:
        DateTime.tryParse((json['fetchedAt'] as String?) ?? '')?.toUtc() ??
        DateTime.now().toUtc(),
  );
}
