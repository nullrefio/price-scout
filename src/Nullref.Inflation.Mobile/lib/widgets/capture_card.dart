import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../models/constants.dart';
import '../services/api_client.dart';
import '../services/capture_queue.dart';
import '../services/inflation_api.dart';
import '../services/waiting_captures.dart';
import '../theme/app_theme.dart';
import '../utils/server_text.dart';
import '../utils/formatters.dart';
import 'action_row.dart';
import 'discard.dart';
import 'status_chip.dart';

/// One capture the server has, with what can be done about it.
class CaptureCard extends StatelessWidget {
  const CaptureCard({super.key, required this.capture, required this.onVerify});

  final Capture capture;
  final Future<void> Function(Capture capture) onVerify;

  Future<void> _discard(BuildContext context) async {
    final api = context.read<InflationApi>();
    final waiting = context.read<WaitingCaptures>();
    final queue = context.read<CaptureQueue>();
    final messenger = ScaffoldMessenger.of(context);
    final discardFailed = context.l10n.fixCouldNotDiscard;
    if (!await confirmDiscard(context)) return;
    try {
      await api.deleteCapture(capture.captureId);
      waiting.remove(capture.captureId);
      queue.forgetPhoto(capture.clientCaptureId);
      // An upload the server took but never confirmed would send it again.
      await queue.delete(capture.clientCaptureId);
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(e is ApiException ? e.message : discardFailed)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final price = capture.price;
    final waiting = capture.status.waitsForContributor;
    final discardable = waiting || capture.status == CaptureStatus.rejected;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTheme.space2),
      child: Card(
        key: ValueKey('capture-${capture.captureId}'),
        child: ListTile(
          title: Text(
            capture.name ??
                capture.scannedBarcode ??
                context.l10n.fixCardLabelPhoto,
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${capture.storeName} · ${formatDateTime(context, capture.observedAt)}',
              ),
              Row(
                children: [
                  Expanded(
                    child: price == null
                        ? const SizedBox.shrink()
                        : Text(
                            '${formatAmount(price, capture.currencyCode)} '
                            '${capture.currencyCode ?? ''}',
                          ),
                  ),
                  StatusIcon(capture.status),
                ],
              ),
              for (final reason in capture.reviewReasons)
                Text(serverText(reason)),
              if (discardable)
                Padding(
                  padding: const EdgeInsets.only(top: AppTheme.space1),
                  child: ActionRow(
                    compact: true,
                    dismiss: TextButton(
                      style: discardStyle(context),
                      onPressed: () => _discard(context),
                      child: Text(context.l10n.commonDiscard),
                    ),
                    confirm: waiting
                        ? FilledButton(
                            style: AppTheme.compactButton,
                            onPressed: () => onVerify(capture),
                            child: Text(context.l10n.commonVerify),
                          )
                        : null,
                  ),
                ),
            ],
          ),
          onTap: waiting ? () => onVerify(capture) : null,
        ),
      ),
    );
  }
}
