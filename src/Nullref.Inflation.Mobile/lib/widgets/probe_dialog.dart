import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Debug-only: one dialog for every wireless probe. It shows [waiting] while
/// [run] works, [run]'s progress text as it arrives, then the result as
/// selectable monospace text with Copy. [cancel] is called if the user stops it.
Future<void> showProbeDialog(
  BuildContext context, {
  required String title,
  required String waiting,
  required Future<String> Function(void Function(String progress) progress) run,
  Future<void> Function()? cancel,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _ProbeDialog(
        title: title, waiting: waiting, run: run, cancel: cancel),
  );
}

class _ProbeDialog extends StatefulWidget {
  const _ProbeDialog(
      {required this.title,
      required this.waiting,
      required this.run,
      this.cancel});
  final String title;
  final String waiting;
  final Future<String> Function(void Function(String)) run;
  final Future<void> Function()? cancel;

  @override
  State<_ProbeDialog> createState() => _ProbeDialogState();
}

class _ProbeDialogState extends State<_ProbeDialog> {
  String? _progress;
  String? _result;
  String? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_go());
  }

  Future<void> _go() async {
    try {
      final text = await widget.run((p) {
        if (mounted) setState(() => _progress = p);
      });
      if (mounted) setState(() => _result = text);
    } catch (e) {
      if (mounted) setState(() => _error = '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final busy = _result == null && _error == null;
    const mono = TextStyle(fontFamily: 'monospace', fontSize: 12);
    return AlertDialog(
      key: const Key('probeDialog'),
      title: Text(busy ? widget.title : _error != null ? 'Nothing read' : widget.title),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          if (busy) const LinearProgressIndicator(),
          if (busy) const SizedBox(height: 8),
          Flexible(
            child: SingleChildScrollView(
              child: busy && _progress == null
                  ? Text(widget.waiting)
                  : SelectableText(_result ?? _error ?? _progress!, style: mono),
            ),
          ),
        ]),
      ),
      actions: [
        if (_result != null)
          TextButton(
            key: const Key('probeCopy'),
            onPressed: () =>
                unawaited(Clipboard.setData(ClipboardData(text: _result!))),
            child: const Text('Copy'),
          ),
        TextButton(
          key: const Key('probeClose'),
          onPressed: () {
            if (busy) unawaited(widget.cancel?.call() ?? Future<void>.value());
            Navigator.of(context).pop();
          },
          child: Text(busy ? 'Cancel' : 'Close'),
        ),
      ],
    );
  }
}
