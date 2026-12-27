import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/nfc_reader.dart';

/// Debug-only: waits for a tag, then shows everything the phone could read.
Future<void> showNfcReadDialog(
  BuildContext context, {
  NfcReader reader = const NfcReader(),
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _NfcReadDialog(reader: reader),
  );
}

class _NfcReadDialog extends StatefulWidget {
  const _NfcReadDialog({required this.reader});
  final NfcReader reader;

  @override
  State<_NfcReadDialog> createState() => _NfcReadDialogState();
}

class _NfcReadDialogState extends State<_NfcReadDialog> {
  String? _text;
  String? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_run());
  }

  Future<void> _run() async {
    try {
      final result = await widget.reader.read();
      if (mounted) setState(() => _text = result.text);
    } on NfcReadFailure catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (e) {
      if (mounted) setState(() => _error = '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final waiting = _text == null && _error == null;
    return AlertDialog(
      key: const Key('nfcDialog'),
      title: Text(
        waiting
            ? 'Hold the phone against the tag'
            : _error != null
            ? 'Nothing read'
            : 'Tag read',
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: waiting
            ? const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  LinearProgressIndicator(),
                  SizedBox(height: 12),
                  Text(
                    'Touch the back of the phone to the label. The NFC '
                    'antenna is usually near the camera. Waits 30 seconds.',
                  ),
                ],
              )
            : SingleChildScrollView(
                child: SelectableText(
                  _text ?? _error!,
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                ),
              ),
      ),
      actions: [
        if (_text != null)
          TextButton(
            key: const Key('nfcCopy'),
            onPressed: () =>
                unawaited(Clipboard.setData(ClipboardData(text: _text!))),
            child: const Text('Copy'),
          ),
        TextButton(
          key: const Key('nfcClose'),
          onPressed: () {
            if (waiting) unawaited(widget.reader.cancel());
            Navigator.of(context).pop();
          },
          child: Text(waiting ? 'Cancel' : 'Close'),
        ),
      ],
    );
  }
}
