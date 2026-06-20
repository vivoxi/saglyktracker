import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../theme/karakum.dart';

/// A rounded progress ring with optional centered big/sub text.
/// Animates from its previous value (never from zero), per the motion spec.
class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.fraction,
    this.size = 128,
    this.stroke = 9,
    this.color,
    this.big,
    this.sub,
    this.bigSize,
    this.subSize,
  });

  final double fraction;
  final double size;
  final double stroke;
  final Color? color;
  final String? big;
  final String? sub;
  final double? bigSize;
  final double? subSize;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    final ringColor = color ?? k.green;
    return SizedBox(
      width: size,
      height: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: fraction.clamp(0, 1)),
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
        builder: (context, value, _) {
          return CustomPaint(
            painter: _RingPainter(
              fraction: value,
              track: k.line,
              color: ringColor,
              stroke: stroke,
            ),
            child: (big == null && sub == null)
                ? null
                : Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (big != null)
                          Text(
                            big!,
                            style: KarakumTheme.serif(
                              size: bigSize ?? (size > 90 ? 22 : 15),
                              color: k.ink,
                            ),
                          ),
                        if (sub != null)
                          Text(
                            sub!.toUpperCase(),
                            style: TextStyle(
                              fontSize: subSize ?? (size > 90 ? 10 : 9),
                              letterSpacing: 0.5,
                              color: k.muted,
                            ),
                          ),
                      ],
                    ),
                  ),
          );
        },
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.fraction,
    required this.track,
    required this.color,
    required this.stroke,
  });

  final double fraction;
  final Color track;
  final Color color;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.width - stroke) / 2;
    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = track;
    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = color;
    canvas.drawCircle(center, radius, trackPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * fraction,
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.fraction != fraction || old.color != color || old.track != track;
}
