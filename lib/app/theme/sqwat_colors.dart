import 'package:flutter/material.dart';

import 'sqwat_tokens.dart';

/// Colores semánticos como [ThemeExtension].
///
/// Aprenderás: ThemeData solo trae los colores de Material (primary, surface…).
/// Con una ThemeExtension añadimos los NUESTROS y los leemos con
/// `context.sq.textMuted`. `lerp` permite animar entre tema claro y oscuro.
@immutable
class SqwatColors extends ThemeExtension<SqwatColors> {
  const SqwatColors({
    required this.bgBase,
    required this.bgSurface,
    required this.bgElevated,
    required this.bgRaised,
    required this.bgBrand,
    required this.borderSubtle,
    required this.borderStrong,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.textOnAccent,
    required this.accent,
    required this.accentHover,
    required this.accentPressed,
    required this.success,
    required this.danger,
    required this.ember,
    required this.sky,
  });

  final Color bgBase;
  final Color bgSurface;
  final Color bgElevated;
  final Color bgRaised;
  final Color bgBrand;
  final Color borderSubtle;
  final Color borderStrong;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color textOnAccent;
  final Color accent;
  final Color accentHover;
  final Color accentPressed;
  final Color success;
  final Color danger;
  final Color ember;
  final Color sky;

  static const dark = SqwatColors(
    bgBase: SqPalette.ink950,
    bgSurface: SqPalette.ink900,
    bgElevated: SqPalette.ink800,
    bgRaised: SqPalette.ink700,
    bgBrand: SqPalette.moss900,
    borderSubtle: SqPalette.ink600,
    borderStrong: SqPalette.ink500,
    textPrimary: SqPalette.bone50,
    textSecondary: SqPalette.bone300,
    textMuted: SqPalette.bone500,
    textOnAccent: SqPalette.ink950,
    accent: SqPalette.volt500,
    accentHover: SqPalette.volt300,
    accentPressed: SqPalette.volt700,
    success: SqPalette.moss300,
    danger: SqPalette.red500,
    ember: SqPalette.ember500,
    sky: SqPalette.sky500,
  );

  @override
  SqwatColors copyWith({Color? accent, Color? bgBase}) => SqwatColors(
    bgBase: bgBase ?? this.bgBase,
    bgSurface: bgSurface,
    bgElevated: bgElevated,
    bgRaised: bgRaised,
    bgBrand: bgBrand,
    borderSubtle: borderSubtle,
    borderStrong: borderStrong,
    textPrimary: textPrimary,
    textSecondary: textSecondary,
    textMuted: textMuted,
    textOnAccent: textOnAccent,
    accent: accent ?? this.accent,
    accentHover: accentHover,
    accentPressed: accentPressed,
    success: success,
    danger: danger,
    ember: ember,
    sky: sky,
  );

  @override
  SqwatColors lerp(SqwatColors? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return SqwatColors(
      bgBase: l(bgBase, other.bgBase),
      bgSurface: l(bgSurface, other.bgSurface),
      bgElevated: l(bgElevated, other.bgElevated),
      bgRaised: l(bgRaised, other.bgRaised),
      bgBrand: l(bgBrand, other.bgBrand),
      borderSubtle: l(borderSubtle, other.borderSubtle),
      borderStrong: l(borderStrong, other.borderStrong),
      textPrimary: l(textPrimary, other.textPrimary),
      textSecondary: l(textSecondary, other.textSecondary),
      textMuted: l(textMuted, other.textMuted),
      textOnAccent: l(textOnAccent, other.textOnAccent),
      accent: l(accent, other.accent),
      accentHover: l(accentHover, other.accentHover),
      accentPressed: l(accentPressed, other.accentPressed),
      success: l(success, other.success),
      danger: l(danger, other.danger),
      ember: l(ember, other.ember),
      sky: l(sky, other.sky),
    );
  }
}
