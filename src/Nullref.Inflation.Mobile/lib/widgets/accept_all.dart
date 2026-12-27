import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../screens/fix_capture_screen.dart';
import '../services/api_client.dart';
import '../services/capture_queue.dart';
import '../services/inflation_api.dart';
import '../services/waiting_captures.dart';
import '../theme/app_theme.dart';
import '../utils/batch_review.dart';
import '../utils/formatters.dart';
import 'action_row.dart';

String _named(Capture c) => c.name ?? c.productBarcode ?? l10n.listUnnamedItem;

/// Sends each capture as the server showed it, through the same call as a
/// single Verify. Returns the names of those the server did not take.
Future<List<String>> verifyCaptures(
  BuildContext context,
  List<Capture> captures,
) async {
  final api = context.read<InflationApi>();
  final held = context.read<WaitingCaptures>();
  final queue = context.read<CaptureQueue>();
  final failed = <String>[];
  for (final capture in captures) {
    try {
      await api.updateCapture(capture.captureId, verifiedAsRead(capture));
      queue.forgetPhoto(capture.clientCaptureId);
      held.remove(capture.captureId);
    } on ApiException catch (e) {
      failed.add('${_named(capture)}: ${e.message}');
    }
  }
  return failed;
}

/// Discards each capture, through the same call as a single Discard. Returns
/// the names of those the server did not take.
Future<List<String>> discardCaptures(
  BuildContext context,
  List<Capture> captures,
) async {
  final api = context.read<InflationApi>();
  final held = context.read<WaitingCaptures>();
  final queue = context.read<CaptureQueue>();
  final failed = <String>[];
  for (final capture in captures) {
    try {
      await api.deleteCapture(capture.captureId);
      queue.forgetPhoto(capture.clientCaptureId);
      held.remove(capture.captureId);
    } on ApiException catch (e) {
      failed.add('${_named(capture)}: ${e.message}');
    }
  }
  return failed;
}

/// Verifies every one of [waiting] with no major flag, after asking. The rest
/// stay. Returns null when nothing was sent.
Future<({int accepted, int skipped, List<String> failed})?> acceptAll(
  BuildContext context,
  List<Capture> waiting,
) async {
  final (:clean, :discrepancy, :amber) = splitForReview(waiting);
  final rest = [...amber, ...discrepancy];
  if (clean.isEmpty) {
    if (rest.isEmpty) return null;
    final flags = {for (final c in rest) ...majorFlags(c)};
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l10n.checkEachNeedsLook(flags.join(', '))),
      ),
    );
    return null;
  }
  final sure = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    builder: (context) => _Confirm(accept: clean, skip: rest),
  );
  if (sure != true || !context.mounted) return null;
  final messenger = ScaffoldMessenger.of(context);
  final strings = context.l10n;
  final failed = await verifyCaptures(context, clean);
  final accepted = clean.length - failed.length;
  messenger.showSnackBar(
    SnackBar(
      content: Text(
        [
          strings.checkSummaryAccepted(accepted),
          if (rest.isNotEmpty) strings.checkSummaryNeedLook(rest.length),
          if (failed.isNotEmpty) strings.checkSummaryFailed(failed.length),
        ].join(', '),
      ),
    ),
  );
  return (accepted: accepted, skipped: rest.length, failed: failed);
}

class _Confirm extends StatelessWidget {
  const _Confirm({required this.accept, required this.skip});

  final List<Capture> accept;
  final List<Capture> skip;

  /// Each flag with how many of the skipped carry it.
  String get _why {
    final counts = <String, int>{};
    for (final capture in skip) {
      for (final flag in majorFlags(capture)) {
        counts[flag] = (counts[flag] ?? 0) + 1;
      }
    }
    return [for (final e in counts.entries) '${e.key} (${e.value})'].join(', ');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final count = accept.length;
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.space4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                context.l10n.checkConfirmAccept(count),
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: AppTheme.space2),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final c in accept)
                      Text(
                        '${_named(c)} · '
                        '${formatAmount(c.price!, c.currencyCode)} '
                        '${c.currencyCode}',
                      ),
                  ],
                ),
              ),
              if (skip.isNotEmpty) ...[
                const SizedBox(height: AppTheme.space2),
                Text(
                  context.l10n.checkStayInList(skip.length, _why),
                  key: const Key('skipped'),
                ),
              ],
              const SizedBox(height: AppTheme.space3),
              ActionRow(
                dismiss: TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text(context.l10n.commonCancel),
                ),
                confirm: FilledButton(
                  key: const Key('confirmAccept'),
                  onPressed: () => Navigator.pop(context, true),
                  child: Text(context.l10n.checkAcceptCount(count)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
