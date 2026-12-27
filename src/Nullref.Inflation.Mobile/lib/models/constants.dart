/// Enums travel as their names. A name this app does not know reads as
/// `unknown`.
library;

import '../l10n/l10n.dart';

enum CaptureStatus {
  unknown('Unknown'),
  pending('Pending'),
  accepted('Accepted'),
  needsReview('NeedsReview'),
  rejected('Rejected'),

  /// Read and valid, and held until the contributor verifies it.
  awaitingVerification('AwaitingVerification');

  const CaptureStatus(this.wire);
  final String wire;
  String get label => switch (this) {
    unknown => l10n.modelStatusUnknown,
    pending => l10n.modelStatusPending,
    accepted => l10n.modelStatusAccepted,
    needsReview => l10n.modelStatusNeedsReview,
    rejected => l10n.modelStatusRejected,
    awaitingVerification => l10n.modelStatusAwaitingVerification,
  };

  /// The server is waiting for the contributor to look at it and press Verify.
  bool get waitsForContributor =>
      this == needsReview || this == awaitingVerification;

  static CaptureStatus fromWire(String? value) =>
      values.firstWhere((e) => e.wire == value, orElse: () => unknown);
}

enum PriceType {
  unknown('Unknown'),
  regular('Regular'),
  promotion('Promotion'),
  loyalty('Loyalty');

  const PriceType(this.wire);
  final String wire;
  String get label => switch (this) {
    unknown => l10n.modelPriceTypeUnknown,
    regular => l10n.modelPriceTypeRegular,
    promotion => l10n.modelPriceTypePromotion,
    loyalty => l10n.modelPriceTypeLoyalty,
  };

  static PriceType fromWire(String? value) =>
      values.firstWhere((e) => e.wire == value, orElse: () => unknown);
}

enum UnitType {
  unknown('Unknown', ''),
  gram('Gram', 'g'),
  kilogram('Kilogram', 'kg'),
  millilitre('Millilitre', 'ml'),
  litre('Litre', 'l'),
  piece('Piece', 'pcs');

  const UnitType(this.wire, this.symbol);
  final String wire;
  final String symbol;

  static UnitType fromWire(String? value) =>
      values.firstWhere((e) => e.wire == value, orElse: () => unknown);
}
