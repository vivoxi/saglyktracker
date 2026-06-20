import 'package:flutter/material.dart';

import '../theme/karakum.dart';

/// The faint carpet-gül motif that whispers behind the Today header — the one
/// place (besides the app icon and share cards) the motif appears.
class GulWatermark extends StatelessWidget {
  const GulWatermark({super.key, this.size = 150});
  final double size;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IgnorePointer(
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _GulPainter(
            color: k.green.withValues(alpha: isDark ? 0.13 : 0.07),
          ),
        ),
      ),
    );
  }
}

class _GulPainter extends CustomPainter {
  _GulPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 100;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2 * s
      ..color = color;

    Path diamond(double cx, double cy, double w, double h) {
      return Path()
        ..moveTo(cx * s, (cy - h) * s)
        ..lineTo((cx + w) * s, cy * s)
        ..lineTo(cx * s, (cy + h) * s)
        ..lineTo((cx - w) * s, cy * s)
        ..close();
    }

    canvas.drawPath(diamond(50, 30, 20, 24), paint);
    canvas.drawPath(diamond(50, 70, 20, 24), paint);
    canvas.drawPath(diamond(30, 50, 24, 20), paint);
    canvas.drawPath(diamond(70, 50, 24, 20), paint);
    canvas.drawCircle(Offset(50 * s, 50 * s), 9 * s, paint);
  }

  @override
  bool shouldRepaint(_GulPainter old) => old.color != color;
}
