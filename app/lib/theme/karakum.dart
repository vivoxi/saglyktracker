import 'package:flutter/material.dart';

/// Bundled font families (declared in pubspec) — no runtime fetching, so the
/// app works fully offline on first launch.
const _sansFamily = 'Hanken Grotesk';
const _serifFamily = 'Spectral';

/// Karakum brand colors not covered by [ColorScheme]: the warm ivory canvas,
/// cream card surfaces, hairline borders and muted ink. Exposed as a
/// [ThemeExtension] so light/dark resolve through `Theme.of(context)`.
@immutable
class KarakumColors extends ThemeExtension<KarakumColors> {
  const KarakumColors({
    required this.canvas,
    required this.surface,
    required this.green,
    required this.terracotta,
    required this.ink,
    required this.muted,
    required this.line,
    required this.onAccent,
    required this.macroCarb,
    required this.macroProtein,
    required this.macroFat,
  });

  final Color canvas;
  final Color surface;
  final Color green;
  final Color terracotta;
  final Color ink;
  final Color muted;
  final Color line;
  final Color onAccent;
  final Color macroCarb;
  final Color macroProtein;
  final Color macroFat;

  static const light = KarakumColors(
    canvas: Color(0xFFF2EAD9),
    surface: Color(0xFFFCF7EC),
    green: Color(0xFF2F4A35),
    terracotta: Color(0xFFC26A41),
    ink: Color(0xFF2B2620),
    muted: Color(0xFF857A68),
    line: Color(0xFFE6DBC4),
    onAccent: Color(0xFFF2EAD9),
    macroCarb: Color(0xFF8AA06B),
    macroProtein: Color(0xFFC26A41),
    macroFat: Color(0xFFC9A24A),
  );

  static const dark = KarakumColors(
    canvas: Color(0xFF16130F),
    surface: Color(0xFF211C16),
    green: Color(0xFF9BBF9F),
    terracotta: Color(0xFFD98559),
    ink: Color(0xFFEFE7D5),
    muted: Color(0xFF9A8F7C),
    line: Color(0xFF322A20),
    onAccent: Color(0xFF16130F),
    macroCarb: Color(0xFF8AA06B),
    macroProtein: Color(0xFFD98559),
    macroFat: Color(0xFFC9A24A),
  );

  @override
  KarakumColors copyWith({
    Color? canvas,
    Color? surface,
    Color? green,
    Color? terracotta,
    Color? ink,
    Color? muted,
    Color? line,
    Color? onAccent,
    Color? macroCarb,
    Color? macroProtein,
    Color? macroFat,
  }) {
    return KarakumColors(
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      green: green ?? this.green,
      terracotta: terracotta ?? this.terracotta,
      ink: ink ?? this.ink,
      muted: muted ?? this.muted,
      line: line ?? this.line,
      onAccent: onAccent ?? this.onAccent,
      macroCarb: macroCarb ?? this.macroCarb,
      macroProtein: macroProtein ?? this.macroProtein,
      macroFat: macroFat ?? this.macroFat,
    );
  }

  @override
  KarakumColors lerp(KarakumColors? other, double t) {
    if (other == null) return this;
    return KarakumColors(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      green: Color.lerp(green, other.green, t)!,
      terracotta: Color.lerp(terracotta, other.terracotta, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      line: Color.lerp(line, other.line, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      macroCarb: Color.lerp(macroCarb, other.macroCarb, t)!,
      macroProtein: Color.lerp(macroProtein, other.macroProtein, t)!,
      macroFat: Color.lerp(macroFat, other.macroFat, t)!,
    );
  }
}

/// Convenience accessor: `context.karakum.green`.
extension KarakumContext on BuildContext {
  KarakumColors get karakum => Theme.of(this).extension<KarakumColors>()!;
}

class KarakumTheme {
  static ThemeData _build(KarakumColors k, Brightness brightness) {
    final base = ThemeData(brightness: brightness, useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: k.canvas,
      colorScheme: base.colorScheme.copyWith(
        brightness: brightness,
        primary: k.green,
        secondary: k.terracotta,
        surface: k.surface,
      ),
      textTheme: base.textTheme
          .apply(fontFamily: _sansFamily, bodyColor: k.ink, displayColor: k.ink),
      extensions: [k],
    );
  }

  static ThemeData light() => _build(KarakumColors.light, Brightness.light);
  static ThemeData dark() => _build(KarakumColors.dark, Brightness.dark);

  /// Spectral serif, used for numbers and headings.
  static TextStyle serif({
    required double size,
    FontWeight weight = FontWeight.w500,
    required Color color,
    double? height,
  }) {
    return TextStyle(
      fontFamily: _serifFamily,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
  }
}
