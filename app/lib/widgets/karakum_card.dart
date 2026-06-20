import 'package:flutter/material.dart';

import '../theme/karakum.dart';

/// Cream surface card with a hairline border — the building block of every
/// screen. Tappable when [onTap] is provided.
class KarakumCard extends StatelessWidget {
  const KarakumCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.fromLTRB(16, 16, 18, 16),
    this.borderColor,
    this.minHeight,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final Color? borderColor;

  /// Minimum content height — used to equalize cards in a grid row without the
  /// overflow risk of [IntrinsicHeight]. Content can still grow past it (e.g.
  /// large text scale), so it never hard-clips.
  final double? minHeight;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    Widget content = Padding(padding: padding, child: child);
    if (minHeight != null) {
      content = ConstrainedBox(
        constraints: BoxConstraints(minHeight: minHeight!),
        child: content,
      );
    }
    return Material(
      color: k.surface,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: borderColor ?? k.line),
          ),
          child: content,
        ),
      ),
    );
  }
}

/// Small uppercase muted label used as card headers.
class CardLabel extends StatelessWidget {
  const CardLabel(this.text, {super.key, this.color});
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 12,
        letterSpacing: 0.5,
        fontWeight: FontWeight.w500,
        color: color ?? k.muted,
      ),
    );
  }
}
