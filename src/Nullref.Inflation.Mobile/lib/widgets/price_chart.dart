import 'package:flutter/material.dart';

/// One value of a [PriceChart], with the label shown under its place on the
/// line.
class ChartPoint {
  const ChartPoint(this.label, this.value);

  final String label;
  final double value;
}

/// A line through values in order, with the lowest and highest marked. Needs at
/// least two points; the caller says what to show for fewer.
class PriceChart extends StatelessWidget {
  const PriceChart({
    super.key,
    required this.points,
    required this.format,
    required this.semanticsLabel,
  });

  final List<ChartPoint> points;
  final String Function(double value) format;
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: semanticsLabel,
      image: true,
      child: ExcludeSemantics(
        child: SizedBox(
          height: 180,
          child: CustomPaint(
            size: Size.infinite,
            painter: _ChartPainter(
              points: points,
              format: format,
              line: scheme.primary,
              grid: scheme.outlineVariant,
              labelStyle: Theme.of(context).textTheme.labelSmall!.copyWith(
                color: scheme.onSurfaceVariant,
                fontSize: 11,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  _ChartPainter({
    required this.points,
    required this.format,
    required this.line,
    required this.grid,
    required this.labelStyle,
  });

  final List<ChartPoint> points;
  final String Function(double value) format;
  final Color line;
  final Color grid;
  final TextStyle labelStyle;

  static const double _left = 52;
  static const double _bottom = 22;
  static const double _top = 8;

  TextPainter _label(String value, {TextAlign align = TextAlign.left}) =>
      TextPainter(
        text: TextSpan(text: value, style: labelStyle),
        textAlign: align,
        textDirection: TextDirection.ltr,
      )..layout();

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;
    final values = points.map((p) => p.value);
    var low = values.reduce((a, b) => a < b ? a : b);
    var high = values.reduce((a, b) => a > b ? a : b);
    if (high - low < 1e-9) {
      low -= 0.5;
      high += 0.5;
    } else {
      final margin = (high - low) * 0.1;
      low -= margin;
      high += margin;
    }
    final width = size.width - _left - 8;
    final height = size.height - _top - _bottom;
    Offset at(int i) => Offset(
      _left + width * i / (points.length - 1),
      _top + height * (1 - (points[i].value - low) / (high - low)),
    );

    final gridPaint = Paint()
      ..color = grid
      ..strokeWidth = 1;
    for (final value in [low, (low + high) / 2, high]) {
      final y = _top + height * (1 - (value - low) / (high - low));
      canvas.drawLine(Offset(_left, y), Offset(size.width, y), gridPaint);
      final label = _label(format(value));
      label.paint(canvas, Offset(0, y - label.height / 2));
    }

    final path = Path()..moveTo(at(0).dx, at(0).dy);
    for (var i = 1; i < points.length; i++) {
      path.lineTo(at(i).dx, at(i).dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = line
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeJoin = StrokeJoin.round,
    );
    for (var i = 0; i < points.length; i++) {
      canvas.drawCircle(at(i), 3.5, Paint()..color = line);
    }

    final first = _label(points.first.label);
    first.paint(canvas, Offset(_left, size.height - first.height));
    final last = _label(points.last.label);
    last.paint(
      canvas,
      Offset(size.width - last.width, size.height - last.height),
    );
  }

  @override
  bool shouldRepaint(_ChartPainter old) =>
      old.points != points || old.line != line || old.labelStyle != labelStyle;
}
