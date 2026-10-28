import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Sonidos cortos de SQWAT (assets/sounds, generados por `tool/make_sounds.py`).
enum SqSound {
  tap('tap.wav'),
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

/// Vibrador del sistema (paquete `vibration`). Interfaz para tests.
abstract interface class SqVibrator {
  /// ¿Hay motor de vibración? (se consulta una vez y se cachea).
  Future<bool> hasVibrator();

  /// Patrón Android: [espera, vibra, espera, vibra…] en ms; [amplitudes] 1–255.
  Future<void> vibrate(List<int> pattern, List<int> amplitudes);
}

/// Patrón de vibración de cada evento: (patrón ms, amplitudes 1–255).
typedef Buzz = ({List<int> pattern, List<int> amp});

/// Sonido + vibración en un solo sitio (docs/04 §4 "feedback").
///
/// Vibración: primero el paquete `vibration` (usa el Vibrator de Android
/// directamente, así funciona aunque el sistema tenga apagada la "vibración
/// al tocar", como pasa por defecto en ColorOS); si no hay vibrador o falla,
/// cae a `HapticFeedback` de Flutter.
///
/// Reglas: activado por defecto, volumen bajo, se mezcla con la música
/// (nunca la pausa) y nada depende de oírlo: siempre hay feedback visual.
abstract final class SqFeedback {
  static bool soundOn = true;
  static bool hapticsOn = true;

  /// Volumen de los efectos (0–1). Bajo a propósito: el gym ya tiene música.
  static double volume = 0.6;

  /// null = sin audio (tests y plataformas sin plugin).
  static SqSoundPlayer? player;

  /// null = solo HapticFeedback.
  static SqVibrator? vibrator;
  static bool? _hasVibrator;

  /// Registro de lo último que sonó/vibró (para tests y diagnóstico).
  @visibleForTesting
  static final List<String> log = [];

  static const Map<String, Buzz> buzz = {
    'selection': (pattern: [0, 12], amp: [0, 90]),
    'medium': (pattern: [0, 40], amp: [0, 180]),
    'heavy': (pattern: [0, 90, 80, 90, 80, 180], amp: [0, 255, 0, 255, 0, 255]),
    'pr': (pattern: [0, 70, 60, 70, 60, 260], amp: [0, 200, 0, 230, 0, 255]),
    'warn': (pattern: [0, 60, 50, 60], amp: [0, 160, 0, 160]),
  };

  static Future<void> _fallback(String kind) => switch (kind) {
    'selection' => HapticFeedback.selectionClick(),
    'medium' => HapticFeedback.mediumImpact(),
    'warn' => HapticFeedback.vibrate(),
    _ => HapticFeedback.heavyImpact(),
  };

  static Future<void> _haptic(String kind) async {
    if (!hapticsOn) return;
    log.add('haptic:$kind');
    final v = vibrator;
    try {
      if (v != null && (_hasVibrator ??= await v.hasVibrator())) {
        final b = buzz[kind]!;
        await v.vibrate(b.pattern, b.amp);
        return;
      }
    } on Object catch (e) {
      debugPrint('SqFeedback: vibración falló ($e), uso HapticFeedback');
    }
    await _fallback(kind);
  }

  static Future<void> _sound(SqSound s) async {
    if (!soundOn) return;
    log.add('sound:${s.name}');
    try {
      await player?.play(s, volume: volume);
    } on Object catch (e) {
      // Un fallo de audio nunca rompe el entreno.
      debugPrint('SqFeedback: sonido ${s.name} falló: $e');
    }
  }

  /// Toque en botón/chip: solo vibración de selección (sin sonido).
  static Future<void> tap() => _haptic('selection');

  /// CTA principal (botón Volt): clic + vibración corta.
  static Future<void> cta() async {
    await Future.wait([_haptic('selection'), _sound(SqSound.tap)]);
  }

  /// Serie confirmada.
  static Future<void> setDone() async {
    await Future.wait([_haptic('medium'), _sound(SqSound.setDone)]);
  }

  /// El descanso terminó.
  static Future<void> restDone() async {
    await Future.wait([_haptic('heavy'), _sound(SqSound.restDone)]);
  }

  /// Nuevo récord personal.
  static Future<void> pr() async {
    await Future.wait([_haptic('pr'), _sound(SqSound.pr)]);
  }

  /// Pitido de cuenta atrás 3-2-1 (modo gimnasio).
  static Future<void> countdown() => _sound(SqSound.tap);

  /// Aviso (borrar, error).
  static Future<void> warn() => _haptic('warn');

  /// Perfil → "Probar sonido": suena aunque el interruptor esté apagado.
  static Future<void> testSound() async {
    final was = soundOn;
    soundOn = true;
    await _sound(SqSound.restDone);
    soundOn = was;
  }

  /// Perfil → "Probar vibración".
  static Future<void> testVibration() async {
    final was = hapticsOn;
    hapticsOn = true;
    await _haptic('heavy');
    hapticsOn = was;
  }

  @visibleForTesting
  static void resetVibratorCache() => _hasVibrator = null;
}
