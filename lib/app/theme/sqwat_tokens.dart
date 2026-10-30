import 'package:flutter/material.dart';

/// Tokens de diseño traducidos desde `design_tokens.json`.
///
/// Aprenderás: un "design token" es una decisión de diseño con nombre
/// (p. ej. `bg/base`). Las pantallas NUNCA usan un hex suelto: usan el token,
/// así cambiar la marca es cambiar este archivo.
abstract final class SqPalette {
  static const ink950 = Color(0xFF070B09);
  static const ink900 = Color(0xFF0C1410);
  static const ink800 = Color(0xFF121D17);
  static const ink700 = Color(0xFF1A2920);
  static const ink600 = Color(0xFF24382C);
  static const ink500 = Color(0xFF3A5444);
  static const moss900 = Color(0xFF0B2A1C);
  static const moss700 = Color(0xFF0F4D30);
  static const moss300 = Color(0xFF4FB884);
  static const volt300 = Color(0xFFD6FF70);
  static const volt500 = Color(0xFFC6FF3D);
  static const volt600 = Color(0xFFB6FF00);
  static const volt700 = Color(0xFF8DBF1A);
  static const moss500 = Color(0xFF1C7A4C);
  static const bone0 = Color(0xFFFFFFFF);
  static const bone50 = Color(0xFFF2F5EF);
  static const bone100 = Color(0xFFE6EBE3);
  static const bone200 = Color(0xFFD3DBD2);
  static const bone300 = Color(0xFFA9B5AC);
  static const bone500 = Color(0xFF6E7C72);
  static const sky500 = Color(0xFF5CE1E6);
  static const ember500 = Color(0xFFFF6B3D);
  static const red500 = Color(0xFFFF4D5E);

  /// Fase 5 (F18): ámbar de aviso "orientativo" y sus fondos oscuros.
  static const amber500 = Color(0xFFFFB547);
  static const amber900 = Color(0xFF3A2E10);
  static const amber950 = Color(0xFF2A230F);
  static const amberCard = Color(0xFF211B0C);
}

/// Espaciado (px). 24 = margen lateral de pantalla.
abstract final class SqSpace {
  static const double xs = 4;
  static const double s = 8;
  static const double m = 12;
  static const double l = 16;
  static const double xl = 20;
  static const double screen = 24;
  static const double xxl = 32;
  static const double xxxl = 40;
  static const double huge = 56;
}

/// Radios de esquina.
abstract final class SqRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double pill = 999;
}

/// Duraciones de movimiento (docs/04 §4).
abstract final class SqMotion {
  static const press = Duration(milliseconds: 80);
  static const tab = Duration(milliseconds: 220);
  static const sheetIn = Duration(milliseconds: 250);
}
