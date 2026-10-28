import 'package:audioplayers/audioplayers.dart';

import 'sq_feedback.dart';

/// Reproductor real con audioplayers. Se MEZCLA con la música (no la pausa ni la baja).
class AudioplayersSoundPlayer implements SqSoundPlayer {
  AudioplayersSoundPlayer() {
    for (final p in _pool) {
      p
        ..setPlayerMode(PlayerMode.lowLatency)
        ..setReleaseMode(ReleaseMode.stop)
        ..setAudioContext(
          AudioContext(
            android: const AudioContextAndroid(
              usageType: AndroidUsageType.assistanceSonification,
              contentType: AndroidContentType.sonification,
              audioFocus: AndroidAudioFocus.none,
            ),
            iOS: AudioContextIOS(
              category: AVAudioSessionCategory.ambient,
              options: const {AVAudioSessionOptions.mixWithOthers},
            ),
          ),
        );
    }
  }

  final _pool = [AudioPlayer(), AudioPlayer()];
  var _next = 0;

  @override
  Future<void> play(SqSound sound, {double volume = 0.45}) {
    final p = _pool[_next];
    _next = (_next + 1) % _pool.length;
    return p.play(AssetSource('sounds/${sound.file}'), volume: volume);
  }
}
