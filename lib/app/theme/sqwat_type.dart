import 'package:flutter/material.dart';

/// Escala tipográfica (docs/04 §1). Fuentes empaquetadas en assets/fonts.
///
/// Display = Barlow Condensed 900 itálica (siempre en MAYÚSCULAS).
/// Cuerpo = Manrope (fuente variable: el peso se elige con fontWeight).
@immutable
class SqwatType extends ThemeExtension<SqwatType> {
  const SqwatType({
    required this.displayXl,
    required this.displayL,
    required this.displayM,
    required this.title,
    required this.bodyL,
    required this.bodyM,
    required this.label,
    required this.button,
    required this.kicker,
    required this.caps,
  });

  final TextStyle displayXl;
  final TextStyle displayL;
  final TextStyle displayM;
  final TextStyle title;
  final TextStyle bodyL;
  final TextStyle bodyM;
  final TextStyle label;

  /// Etiqueta de botón: Barlow Black Italic 20, tracking 0,6 (Figma `btn`).
  final TextStyle button;

  /// Antetítulo Volt sobre los títulos grandes: Manrope 800, 13, tracking 2.
  final TextStyle kicker;

  /// Mayúsculas pequeñas de tarjetas/secciones: Manrope 800, 11, tracking 1,2.
  final TextStyle caps;

  static const display = 'BarlowCondensed';
  static const body = 'Manrope';

  static TextStyle _display(double size, Color c) => TextStyle(
    fontFamily: display,
    fontSize: size,
    fontWeight: FontWeight.w900,
    fontStyle: FontStyle.italic,
    letterSpacing: -size * 0.02,
    height: 0.95,
    color: c,
  );

  factory SqwatType.fromColor(Color c) => SqwatType(
    displayXl: _display(72, c),
    displayL: _display(56, c),
    displayM: _display(40, c),
    title: _display(24, c),
    bodyL: TextStyle(fontFamily: body, fontSize: 17, fontWeight: FontWeight.w600, color: c),
    bodyM: TextStyle(fontFamily: body, fontSize: 15, fontWeight: FontWeight.w500, color: c),
    label: TextStyle(
      fontFamily: body,
      fontSize: 13,
      fontWeight: FontWeight.w800,
      letterSpacing: 1.2,
      color: c,
    ),
    button: _display(20, c).copyWith(letterSpacing: 0.6, height: 1),
    kicker: TextStyle(
      fontFamily: body,
      fontSize: 13,
      fontWeight: FontWeight.w800,
      letterSpacing: 2,
      color: c,
    ),
    caps: TextStyle(
      fontFamily: body,
      fontSize: 11,
      fontWeight: FontWeight.w800,
      letterSpacing: 1.2,
      color: c,
    ),
  );

  @override
  SqwatType copyWith() => this;

  @override
  SqwatType lerp(SqwatType? other, double t) {
    if (other == null) return this;
    TextStyle l(TextStyle a, TextStyle b) => TextStyle.lerp(a, b, t)!;
    return SqwatType(
      displayXl: l(displayXl, other.displayXl),
      displayL: l(displayL, other.displayL),
      displayM: l(displayM, other.displayM),
      title: l(title, other.title),
      bodyL: l(bodyL, other.bodyL),
      bodyM: l(bodyM, other.bodyM),
      label: l(label, other.label),
      button: l(button, other.button),
      kicker: l(kicker, other.kicker),
      caps: l(caps, other.caps),
    );
  }
}
