import 'package:flutter/material.dart';

import '../models/trends_overview.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';

/// An index over months: the chosen series, and behind it a quieter one to
/// compare with. Touching or dragging picks a month.
class IndexChart extends StatelessWidget {
  const IndexChart({
    super.key,
    required this.points,
    this.compare,
    required this.selected,
    required this.onSelected,
    required this.semanticsLabel,
  });

  final List<IndexPoint> points;
  final List<IndexPoint>? compare;

  /// The index into [points] that is marked.
  final int selected;
  final ValueChanged<int> onSelected;
  final String semanticsLabel;

  static const double _left = 40;
  static const double _right = 8;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: semanticsLabel,
      image: true,
      child: ExcludeSemantics(
        child: LayoutBuilder(
          builder: (context, constraints) {
            void pick(Offset at) {
              final width = constraints.maxWidth - _left - _right;
              final share = ((at.dx - _left) / width).clamp(0.0, 1.0);
              onSelected((share * (points.length - 1)).round());
            }

            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapDown: (details) => pick(details.localPosition),
              onHorizontalDragUpdate: (details) => pick(details.localPosition),
              child: SizedBox(
                height: 190,
                width: double.infinity,
                child: CustomPaint(
                  painter: _IndexPainter(
                    points: points,
                    compare: compare,
                    selected: selected.clamp(0, points.length - 1),
                    line: scheme.primary,
                    quiet: scheme.secondary,
                    grid: scheme.outlineVariant,
                    surface: scheme.surfaceContainer,
                    labelStyle: Theme.of(context).textTheme.labelSmall!
                        .copyWith(color: scheme.onSurfaceVariant, fontSize: 11),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _IndexPainter extends CustomPainter {
  _IndexPainter({
    required this.points,
    required this.compare,
    required this.selected,
    required this.line,
    required this.quiet,
    required this.grid,
    required this.surface,
    required this.labelStyle,
  });

  final List<IndexPoint> points;
  final List<IndexPoint>? compare;
  final int selected;
  final Color line;
  final Color quiet;
  final Color grid;
  final Color surface;
  final TextStyle labelStyle;

  static const double _top = 8;
  static const double _bottom = 22;

  TextPainter _label(String value) => TextPainter(
    text: TextSpan(text: value, style: labelStyle),
    textDirection: TextDirection.ltr,
  )..layout();

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;
    final values = [
      for (final p in points) p.value.toDouble(),
      for (final p in compare ?? const <IndexPoint>[]) p.value.toDouble(),
    ];
    var low = values.reduce((a, b) => a < b ? a : b).floorToDouble();
    var high = values.reduce((a, b) => a > b ? a : b).ceilToDouble();
    if (high - low < 2) {
      low -= 1;
      high += 1;
    }
    const left = IndexChart._left;
    final width = size.width - left - IndexChart._right;
    final height = size.height - _top - _bottom;
    final first = points.first.month;
    final months = _monthsBetween(first, points.last.month);
    double y(num v) => _top + height * (1 - (v - low) / (high - low));
    Offset at(IndexPoint p) => Offset(
      left + width * _monthsBetween(first, p.month) / months,
      y(p.value),
    );

    final gridPaint = Paint()
      ..color = grid
      ..strokeWidth = 1;
    for (final value in [low, (low + high) / 2, high]) {
      canvas.drawLine(
        Offset(left, y(value)),
        Offset(size.width, y(value)),
        gridPaint,
      );
      final label = _label(formatNumber(value.round()));
      label.paint(canvas, Offset(0, y(value) - label.height / 2));
    }

    void series(List<IndexPoint> data, Color color, double stroke) {
      final visible = data.where((p) => !p.month.isBefore(first)).toList();
      if (visible.length < 2) return;
      final path = Path()..moveTo(at(visible.first).dx, at(visible.first).dy);
      for (final p in visible.skip(1)) {
        path.lineTo(at(p).dx, at(p).dy);
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..strokeJoin = StrokeJoin.round,
      );
    }

    if (compare != null) series(compare!, quiet, 1.5);
    series(points, line, 2.5);

    final mark = at(points[selected]);
    canvas.drawLine(
      Offset(mark.dx, _top),
      Offset(mark.dx, _top + height),
      gridPaint,
    );
    canvas.drawCircle(mark, 6, Paint()..color = surface);
    canvas.drawCircle(mark, 4, Paint()..color = line);

    final from = _label(formatShortMonth(first));
    from.paint(canvas, Offset(left, size.height - from.height));
    final to = _label(formatShortMonth(points.last.month));
    to.paint(canvas, Offset(size.width - to.width, size.height - to.height));
  }

  static int _monthsBetween(DateTime a, DateTime b) =>
      (b.year - a.year) * 12 + b.month - a.month;

  @override
  bool shouldRepaint(_IndexPainter old) =>
      old.points != points ||
      old.compare != compare ||
      old.selected != selected ||
      old.line != line;
}

/// A name, its value in words, and a bar showing how big it is beside the
/// others. The words carry the meaning, so the colour never has to.
class BarRow extends StatelessWidget {
  const BarRow({
    super.key,
    required this.label,
    required this.value,
    required this.share,
    required this.color,
    this.onTap,
  });

  final String label;
  final String value;

  /// 0 to 1 of the longest bar.
  final double share;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: onTap == null ? 0 : AppTheme.touchMin,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppTheme.space1),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // The value moves under the name when both do not fit.
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: AppTheme.space3,
                children: [
                  Text(label),
                  Text(value, style: theme.textTheme.labelLarge),
                ],
              ),
              const SizedBox(height: AppTheme.space1),
              Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: share.clamp(0.02, 1.0),
                  child: Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: const BorderRadius.horizontal(
                        right: Radius.circular(4),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
