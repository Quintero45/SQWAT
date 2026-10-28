import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Errores globales (F10): nada debe cerrar la app de golpe.
///
/// - Errores de Flutter (build/layout): se registran y, en release, el widget
///   roto se sustituye por un panel discreto en vez de la pantalla roja/gris.
/// - Errores asíncronos sin capturar: se registran y se marcan como manejados.
class SqErrors {
  SqErrors._();

  /// Últimos errores (para depurar desde Perfil en fases siguientes).
  static final List<String> recent = [];

  static void record(Object e, StackTrace? s) {
    recent.add('$e');
    if (recent.length > 20) recent.removeAt(0);
    debugPrint('SQWAT error: $e\n$s');
  }

  static void install() {
    final previous = FlutterError.onError;
    FlutterError.onError = (details) {
      record(details.exception, details.stack);
      if (kDebugMode) previous?.call(details);
    };
    PlatformDispatcher.instance.onError = (e, s) {
      record(e, s);
      return true;
    };
    if (kReleaseMode) ErrorWidget.builder = (_) => const _BrokenWidget();
  }
}

class _BrokenWidget extends StatelessWidget {
  const _BrokenWidget();

  @override
  Widget build(BuildContext context) => Container(
    color: const Color(0xFF101512),
    alignment: Alignment.center,
    padding: const EdgeInsets.all(12),
    child: const Icon(Icons.error_outline, color: Color(0xFFC6FF3D), size: 28),
  );
}
