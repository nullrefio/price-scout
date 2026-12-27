import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/constants.dart';

/// The one place a capture's status is given words, an icon and colours, so
/// that colour is never the only signal.
class StatusChip extends StatelessWidget {
  const StatusChip._(this.label, this.icon, this._colors);

  factory StatusChip.server(CaptureStatus status) => switch (status) {
    CaptureStatus.accepted => StatusChip._(
      status.label,
      Icons.check_circle_outline,
      (s) => (s.primaryContainer, s.onPrimaryContainer),
    ),
    CaptureStatus.needsReview => StatusChip._(
      status.label,
      Icons.edit_note,
      (s) => (s.tertiaryContainer, s.onTertiaryContainer),
    ),
    CaptureStatus.awaitingVerification => StatusChip._(
      status.label,
      Icons.fact_check_outlined,
      (s) => (s.tertiaryContainer, s.onTertiaryContainer),
    ),
    CaptureStatus.rejected => StatusChip._(
      status.label,
      Icons.block,
      (s) => (s.errorContainer, s.onErrorContainer),
    ),
    CaptureStatus.pending => StatusChip._(
      status.label,
      Icons.hourglass_empty,
      (s) => (s.secondaryContainer, s.onSecondaryContainer),
    ),
    CaptureStatus.unknown => StatusChip._(
      status.label,
      Icons.help_outline,
      (s) => (s.surfaceContainerHighest, s.onSurface),
    ),
  };

  factory StatusChip.waiting() => StatusChip._(
    l10n.chipWaiting,
    Icons.cloud_queue,
    (s) => (s.secondaryContainer, s.onSecondaryContainer),
  );

  factory StatusChip.uploading() => StatusChip._(
    l10n.chipUploading,
    Icons.cloud_upload_outlined,
    (s) => (s.secondaryContainer, s.onSecondaryContainer),
  );

  factory StatusChip.failed() => StatusChip._(
    l10n.chipUploadRefused,
    Icons.error_outline,
    (s) => (s.errorContainer, s.onErrorContainer),
  );

  final String label;
  final IconData icon;
  final (Color, Color) Function(ColorScheme) _colors;

  /// Background and foreground, shared with [StatusIcon].
  (Color, Color) colors(ColorScheme scheme) => _colors(scheme);

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = _colors(Theme.of(context).colorScheme);
    return Chip(
      avatar: Icon(icon, size: 16, color: foreground),
      label: Text(label),
      labelStyle: TextStyle(color: foreground),
      backgroundColor: background,
      side: BorderSide.none,
      visualDensity: VisualDensity.compact,
    );
  }
}

/// A capture status as a small coloured icon, for a card's corner. The words
/// are the tooltip and the screen-reader label; the legend on Sent captures
/// lists them all.
class StatusIcon extends StatelessWidget {
  const StatusIcon(this.status, {super.key});

  final CaptureStatus status;

  @override
  Widget build(BuildContext context) {
    final chip = StatusChip.server(status);
    final (background, foreground) = chip.colors(Theme.of(context).colorScheme);
    return Tooltip(
      message: chip.label,
      child: Semantics(
        label: chip.label,
        child: ExcludeSemantics(
          child: CircleAvatar(
            key: ValueKey('status-${status.wire}'),
            radius: 12,
            backgroundColor: background,
            child: Icon(chip.icon, size: 16, color: foreground),
          ),
        ),
      ),
    );
  }
}
