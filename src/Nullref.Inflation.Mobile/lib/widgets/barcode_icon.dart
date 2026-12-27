import 'package:flutter/material.dart';

/// A plain barcode, drawn here because Material Icons has none: its
/// `barcode_reader` is a handheld scanner. Sized and coloured like an [Icon].
class BarcodeIcon extends StatelessWidget {
  const BarcodeIcon({super.key, required this.semanticLabel});

  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    return Semantics(
      label: semanticLabel,
      child: CustomPaint(
        size: Size.square(theme.size ?? 24),
        painter: _Bars(theme.color ?? Theme.of(context).colorScheme.onSurface),
      ),
    );
  }
}

class _Bars extends CustomPainter {
  const _Bars(this.color);

  final Color color;

  /// Left edge and width of each bar on a 24 unit square.
  static const List<(double, double)> _bars = [
    (2, 2),
    (5, 1),
    (7.5, 2.5),
    (11.5, 1),
    (14, 1),
    (16.5, 2.5),
    (20.5, 1.5),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final unit = size.width / 24;
    final paint = Paint()..color = color;
    for (final (left, width) in _bars) {
      canvas.drawRect(
        Rect.fromLTWH(left * unit, 4 * unit, width * unit, 16 * unit),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_Bars old) => old.color != color;
}
