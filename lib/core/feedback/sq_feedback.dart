import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Sonidos cortos de SQWAT (assets/sounds, generados por `tool/make_sounds.py`).
enum SqSound {
  setDone('set_done.wav'),
  restDone('rest_done.wav'),
  pr('pr.wav');

  const SqSound(this.file);
  final String file;
}

/// Reproduce un [SqSound]. Interfaz para poder cambiarla en tests.
abstract interface class SqSoundPlayer {
  Future<void> play(SqSound sound, {double volume});
}

/// Sonido + vibración en un solo sitio (docs/04 §4 "feedback").
///
/// Aprenderás: un "servicio estático" sencillo basta aquí porque el estado es
/// mínimo (dos interruptores) y se usa desde muchos widgets. Los ajustes se
/// guardan en `app_meta` (ver `feedbackSettingsProvider`) y se copian aquí.
///
/// Reglas: activado por defecto, volumen bajo, se mezcla con la música
/// (nunca la pausa) y nada depende de oírlo: siempre hay feedback visual.
abstract final class SqFeedback {
  static bool soundOn = true;
  static bool hapticsOn = true;

  /// Volumen de los efectos (0–1). Bajo a propósito: el gym ya tiene música.
  static double volume = 0.45;

  /// null = sin audio (tests y plataformas sin plugin).
  static SqSoundPlayer? player;

  /// Registro de lo último que sonó/vibró (para tests).
  @visibleForTesting
  static final List<String> log = [];

  static Future<void> _haptic(String kind, Future<void> Function() fn) async {
    if (!hapticsOn) return;
    log.add('haptic:$kind');
    await fn();
  }

  static Future<void> _sound(SqSound s) async {
    if (!soundOn) return;
    log.add('sound:${s.name}');
    try {
      await player?.play(s, volume: volume);
    } on Object catch (e) {
      // Un fallo de audio nunca rompe el entreno.
      debugPrint('SqFeedback: $e');
    }
  }

  /// Toque en botón/chip: solo vibración de selección (sin sonido).
  static Future<void> tap() => _haptic('selection', HapticFeedback.selectionClick);

  /// Serie confirmada.
  static Future<void> setDone() async {
    await Future.wait([_haptic('medium', HapticFeedback.mediumImpact), _sound(SqSound.setDone)]);
  }

  /// El descanso terminó.
  static Future<void> restDone() async {
    await Future.wait([_haptic('heavy', HapticFeedback.heavyImpact), _sound(SqSound.restDone)]);
  }

  /// Nuevo récord personal.
  static Future<void> pr() async {
    await Future.wait([
      _haptic('pr', () async {
        await HapticFeedback.heavyImpact();
        await Future<void>.delayed(const Duration(milliseconds: 120));
        await HapticFeedback.heavyImpact();
      }),
      _sound(SqSound.pr),
    ]);
  }

  /// Aviso (borrar, error).
  static Future<void> warn() => _haptic('warn', HapticFeedback.vibrate);
}
