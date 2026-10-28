import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:vibration/vibration.dart';

import 'sq_feedback.dart';

/// Reproductor real con audioplayers. Se MEZCLA con la música (no la pausa ni la baja).
///
/// Android: un AudioPlayer por sonido en modo `mediaPlayer` con la fuente ya
/// cargada (el modo lowLatency/SoundPool carga en segundo plano y la primera
/// reproducción puede no sonar). Uso `media` (volumen multimedia) en vez de
/// `sonification`: en ColorOS el volumen de "sistema" suele estar en 0.
class AudioplayersSoundPlayer implements SqSoundPlayer {
  AudioplayersSoundPlayer() {
    for (final s in SqSound.values) {
      final p = AudioPlayer(playerId: 'sq_${s.name}');
      _players[s] = p;
      _ready[s] = _init(p, s);
    }
  }

  static final _ctx = AudioContext(
    android: const AudioContextAndroid(
      // usageType: media (por defecto) = volumen multimedia.
      contentType: AndroidContentType.sonification,
      audioFocus: AndroidAudioFocus.none,
    ),
    iOS: AudioContextIOS(
      category: AVAudioSessionCategory.ambient,
      options: const {AVAudioSessionOptions.mixWithOthers},
    ),
  );

  final _players = <SqSound, AudioPlayer>{};
  final _ready = <SqSound, Future<void>>{};

  Future<void> _init(AudioPlayer p, SqSound s) async {
    try {
      await p.setAudioContext(_ctx);
      await p.setReleaseMode(ReleaseMode.stop);
      await p.setSource(AssetSource('sounds/${s.file}'));
      debugPrint('SqFeedback: ${s.file} cargado');
    } on Object catch (e) {
      debugPrint('SqFeedback: no se pudo cargar ${s.file}: $e');
    }
  }

  @override
  Future<void> play(SqSound sound, {double volume = 0.6}) async {
    await _ready[sound];
    final p = _players[sound]!;
    await p.stop();
    await p.setVolume(volume);
    await p.resume();
  }
}

/// Vibrador real (paquete `vibration`, permiso VIBRATE en el manifest).
class PackageVibrator implements SqVibrator {
  bool? _amp;

  @override
  Future<bool> hasVibrator() async {
    final has = await Vibration.hasVibrator();
    _amp = await Vibration.hasAmplitudeControl();
    debugPrint('SqFeedback: vibrador=$has amplitud=$_amp');
    return has;
  }

  @override
  Future<void> vibrate(List<int> pattern, List<int> amplitudes) => _amp == true
      ? Vibration.vibrate(pattern: pattern, intensities: amplitudes)
      : Vibration.vibrate(pattern: pattern);
}
