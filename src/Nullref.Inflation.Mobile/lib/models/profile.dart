import '../utils/formatters.dart';

/// What the server holds about this device's anonymous account.
class Profile {
  const Profile({
    required this.contributorId,
    required this.signedUpAt,
    required this.captureCount,
    required this.acceptedCount,
    required this.needsReviewCount,
    required this.pendingCount,
    required this.productCount,
    required this.storeCount,
    required this.sessionCount,
    required this.sessionScanCount,
    required this.scanningMinutes,
    required this.scansThisWeek,
    required this.weekStreak,
  });

  final String contributorId;
  final DateTime signedUpAt;
  final int captureCount;
  final int acceptedCount;
  final int needsReviewCount;
  final int pendingCount;
  final int productCount;
  final int storeCount;
  final int sessionCount;
  final int sessionScanCount;
  final int scanningMinutes;
  final int scansThisWeek;

  /// Weeks in a row with at least one scan.
  final int weekStreak;

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    contributorId: json['contributorId'].toString(),
    signedUpAt: parseApiDate(json['signedUpAt'] as String),
    captureCount: (json['captureCount'] as num).toInt(),
    acceptedCount: (json['acceptedCount'] as num).toInt(),
    needsReviewCount: (json['needsReviewCount'] as num).toInt(),
    pendingCount: (json['pendingCount'] as num).toInt(),
    productCount: (json['productCount'] as num).toInt(),
    storeCount: (json['storeCount'] as num).toInt(),
    sessionCount: (json['sessionCount'] as num).toInt(),
    sessionScanCount: (json['sessionScanCount'] as num).toInt(),
    scanningMinutes: (json['scanningMinutes'] as num).toInt(),
    scansThisWeek: (json['scansThisWeek'] as num).toInt(),
    weekStreak: (json['weekStreak'] as num).toInt(),
  );
}
