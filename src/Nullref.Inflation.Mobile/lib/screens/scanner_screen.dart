import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../utils/gtin.dart';
import '../widgets/state_views.dart';

/// The digits to use for a detected barcode, or null when it is not a valid
/// product code.
String? productCode(String? raw, BarcodeFormat format) {
  if (raw == null) return null;
  final code = format == BarcodeFormat.upcE ? expandUpcE(raw) : raw;
  return code != null && validGtin(code) != null ? code : null;
}

/// The barcode formats a product or shelf code is printed in.
const List<BarcodeFormat> productFormats = [
  BarcodeFormat.ean13,
  BarcodeFormat.ean8,
  BarcodeFormat.upcA,
  BarcodeFormat.upcE,
  BarcodeFormat.itf14,
];

/// What is looked for in a photo: the product formats, and the others a tag
/// or package may carry, which are reported but never taken for a product.
const List<BarcodeFormat> photoFormats = [
  ...productFormats,
  BarcodeFormat.code128,
  BarcodeFormat.qrCode,
];

/// Stands in for the camera: it is given what the camera would report to.
typedef ScanPreview =
    Widget Function(void Function(BarcodeCapture capture) onDetect);

/// Scans one barcode in a sheet over the current screen. The digits, or null
/// when the person leaves without one. With [productOnly], a shop's own code
/// is refused and scanning goes on.
Future<String?> showBarcodeScanner(
  BuildContext context, {
  required String title,
  String? hint,
  bool productOnly = false,
  ScanPreview? preview,
}) => showModalBottomSheet<String>(
  context: context,
  // Over the tab bar too.
  useRootNavigator: true,
  isScrollControlled: true,
  useSafeArea: true,
  // A drag meant to steady the phone must not close it.
  enableDrag: false,
  builder: (_) => ScannerSheet(
    title: title,
    hint: hint,
    productOnly: productOnly,
    preview: preview,
  ),
);

class ScannerSheet extends StatefulWidget {
  const ScannerSheet({
    super.key,
    this.title,
    this.hint,
    this.productOnly = false,
    this.preview,
  });

  /// Null shows the general title.
  final String? title;

  /// What is being scanned for; the way out then reads "Skip".
  final String? hint;

  final bool productOnly;
  final ScanPreview? preview;

  @override
  State<ScannerSheet> createState() => _ScannerSheetState();
}

class _ScannerSheetState extends State<ScannerSheet> {
  late final MobileScannerController? _controller = widget.preview == null
      ? MobileScannerController(formats: productFormats)
      : null;
  bool _done = false;
  String? _refused;

  void _onDetect(BarcodeCapture capture) {
    // Several frames can report before the sheet has closed.
    if (_done || !mounted) return;
    String? refused;
    for (final barcode in capture.barcodes) {
      final code = productCode(barcode.rawValue, barcode.format);
      if (code == null) {
        refused ??= context.l10n.scanBadRead;
      } else if (widget.productOnly && !isProductCode(code)) {
        refused = context.l10n.scanShopCode;
      } else {
        _done = true;
        unawaited(HapticFeedback.mediumImpact());
        Navigator.of(context).pop(code);
        return;
      }
    }
    if (refused != null && refused != _refused) {
      setState(() => _refused = refused);
    }
  }

  @override
  void dispose() {
    // Releases the camera.
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final media = MediaQuery.of(context);
    // Under half the screen, but never too low to hold a preview.
    final height = (media.size.height * 0.45).clamp(
      320.0,
      media.size.height < 320 ? 320.0 : media.size.height,
    );
    final controller = _controller;
    return SizedBox(
      height: height,
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title ?? context.l10n.scanTitle,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                if (controller != null) _torch(controller),
              ],
            ),
            if (widget.hint != null)
              Text(widget.hint!, maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: AppTheme.space2),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    widget.preview?.call(_onDetect) ?? _camera(controller!),
                    IgnorePointer(child: _frame(theme.colorScheme.primary)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.space2),
            Text(
              _refused ?? context.l10n.scanHold,
              key: const Key('scanMessage'),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: _refused == null ? null : theme.colorScheme.error,
              ),
            ),
            const SizedBox(height: AppTheme.space2),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                key: const Key('scanClose'),
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  widget.hint == null
                      ? context.l10n.commonCancel
                      : context.l10n.scanSkip,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _camera(MobileScannerController controller) => MobileScanner(
    controller: controller,
    onDetect: _onDetect,
    errorBuilder: (context, error) => SingleChildScrollView(
      child: ErrorView(message: context.l10n.scanNoCamera),
    ),
  );

  /// A wide, low window: the shape of a barcode.
  Widget _frame(Color color) => Center(
    child: FractionallySizedBox(
      widthFactor: 0.8,
      heightFactor: 0.45,
      child: DecoratedBox(
        key: const Key('scanFrame'),
        decoration: BoxDecoration(
          border: Border.all(color: color, width: 2),
          borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
        ),
      ),
    ),
  );

  /// The same flashlight button as the scan screen: always there, amber when
  /// the lamp is on. A phone with no lamp just ignores the press.
  Widget _torch(MobileScannerController controller) =>
      ValueListenableBuilder<MobileScannerState>(
        valueListenable: controller,
        builder: (context, state, _) => IconButton(
          key: const Key('torch'),
          tooltip: context.l10n.scanTorch,
          isSelected: state.torchState == TorchState.on,
          icon: const Icon(Icons.flash_off),
          selectedIcon: const Icon(Icons.flash_on, color: Colors.amber),
          onPressed: () async {
            try {
              await controller.toggleTorch();
            } catch (_) {
              // No lamp on this camera: the button does nothing.
            }
          },
        ),
      );
}
