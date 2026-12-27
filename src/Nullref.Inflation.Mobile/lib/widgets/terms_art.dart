import 'package:flutter/material.dart';

/// The picture above the privacy and terms text: a page of terms being signed,
/// with a shield for the privacy half. Drawn, so it follows the theme and stays
/// sharp at any size.
class TermsArt extends StatelessWidget {
  const TermsArt({super.key});

  static const Size size = Size(200, 160);

  @override
  Widget build(BuildContext context) => Center(
    child: CustomPaint(
      size: size,
      painter: _TermsPainter(Theme.of(context).colorScheme),
    ),
  );
}

class _TermsPainter extends CustomPainter {
  const _TermsPainter(this.colors);

  final ColorScheme colors;

  @override
  void paint(Canvas canvas, Size size) {
    Paint fill(Color color) => Paint()..color = color;
    Paint line(Color color, [double width = 3]) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawCircle(
      const Offset(100, 80),
      76,
      fill(colors.surfaceContainerHigh),
    );

    // The page, with its top right corner folded over.
    final page = Path()
      ..moveTo(60, 18)
      ..lineTo(122, 18)
      ..lineTo(146, 42)
      ..lineTo(146, 136)
      ..quadraticBezierTo(146, 142, 140, 142)
      ..lineTo(60, 142)
      ..quadraticBezierTo(54, 142, 54, 136)
      ..lineTo(54, 24)
      ..quadraticBezierTo(54, 18, 60, 18)
      ..close();
    final fold = Path()
      ..moveTo(122, 18)
      ..lineTo(122, 36)
      ..quadraticBezierTo(122, 42, 128, 42)
      ..lineTo(146, 42);
    canvas
      ..drawPath(page, fill(colors.surfaceContainerLowest))
      ..drawPath(page, line(colors.onSurfaceVariant))
      ..drawPath(fold, line(colors.onSurfaceVariant));

    // A heading and two agreed points.
    canvas.drawLine(
      const Offset(68, 38),
      const Offset(106, 38),
      line(colors.onSurface, 5),
    );
    for (final y in [58.0, 78.0]) {
      final tick = Path()
        ..moveTo(68, y)
        ..lineTo(72, y + 4)
        ..lineTo(79, y - 4);
      canvas
        ..drawPath(tick, line(colors.primary))
        ..drawLine(Offset(88, y), Offset(132, y), line(colors.outline));
    }

    // The signature and the line under it.
    final signature = Path()
      ..moveTo(84, 116)
      ..cubicTo(90, 98, 98, 100, 94, 112)
      ..cubicTo(92, 122, 102, 116, 106, 108)
      ..cubicTo(108, 118, 112, 118, 116, 110)
      ..quadraticBezierTo(119, 116, 126, 113);
    canvas
      ..drawPath(signature, line(colors.primary))
      ..drawLine(
        const Offset(82, 126),
        const Offset(134, 126),
        line(colors.outline, 2),
      );

    // The pen, its nib at the end of the signature.
    canvas
      ..save()
      ..translate(126, 113)
      ..rotate(-0.8);
    final nib = Path()
      ..moveTo(0, 0)
      ..lineTo(13, -6)
      ..lineTo(13, 6)
      ..close();
    canvas
      ..drawPath(nib, fill(colors.onSurface))
      ..drawRRect(
        RRect.fromLTRBR(13, -6, 62, 6, const Radius.circular(3)),
        fill(colors.primary),
      )
      ..drawLine(
        const Offset(50, -6),
        const Offset(50, 6),
        line(colors.onPrimary, 2),
      )
      ..restore();

    // The shield.
    final shield = Path()
      ..moveTo(52, 90)
      ..quadraticBezierTo(64, 100, 76, 100)
      ..lineTo(76, 116)
      ..quadraticBezierTo(74, 136, 52, 146)
      ..quadraticBezierTo(30, 136, 28, 116)
      ..lineTo(28, 100)
      ..quadraticBezierTo(40, 100, 52, 90)
      ..close();
    final check = Path()
      ..moveTo(41, 117)
      ..lineTo(49, 125)
      ..lineTo(64, 109);
    canvas
      ..drawPath(shield, fill(colors.primaryContainer))
      ..drawPath(shield, line(colors.onPrimaryContainer))
      ..drawPath(check, line(colors.onPrimaryContainer, 5));
  }

  @override
  bool shouldRepaint(_TermsPainter old) => old.colors != colors;
}
