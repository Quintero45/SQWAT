import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/feedback/sq_feedback.dart';

class _Player implements SqSoundPlayer {
  final played = <SqSound>[];
  @override
  Future<void> play(SqSound sound, {double volume = 1}) async => played.add(sound);
}

class _Vib implements SqVibrator {
  _Vib({this.has = true});
  final bool has;
  final calls = <List<int>>[];
  @override
  Future<bool> hasVibrator() async => has;
  @override
  Future<void> vibrate(List<int> pattern, List<int> amplitudes) async => calls.add(pattern);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _Player player;
  late List<String> haptics;

  setUp(() {
    player = _Player();
    haptics = [];
    SqFeedback.player = player;
    SqFeedback.soundOn = true;
    SqFeedback.hapticsOn = true;
    SqFeedback.resetVibratorCache();
    SqFeedback.log.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (c) async {
        if (c.method == 'HapticFeedback.vibrate') haptics.add('${c.arguments}');
        return null;
      },
    );
  });
  tearDown(() {
    SqFeedback.player = null;
    SqFeedback.vibrator = null;
  });

  test('por defecto sonido y vibración están activados', () {
    expect(SqFeedback.soundOn && SqFeedback.hapticsOn, isTrue);
  });

  test('serie, descanso, PR y CTA suenan y vibran con el paquete vibration', () async {
    final v = _Vib();
    SqFeedback.vibrator = v;
    await SqFeedback.setDone();
    await SqFeedback.restDone();
    await SqFeedback.pr();
    await SqFeedback.cta();
    expect(player.played, [SqSound.setDone, SqSound.restDone, SqSound.pr, SqSound.tap]);
    expect(v.calls, hasLength(4));
    expect(haptics, isEmpty); // no hizo falta el respaldo
  });

  test('sin vibrador cae a HapticFeedback', () async {
    SqFeedback.vibrator = _Vib(has: false);
    await SqFeedback.setDone();
    expect(haptics, ['HapticFeedbackType.mediumImpact']);
  });

  test('los interruptores apagan de verdad', () async {
    final v = _Vib();
    SqFeedback.vibrator = v;
    SqFeedback.soundOn = false;
    SqFeedback.hapticsOn = false;
    await SqFeedback.pr();
    expect(player.played, isEmpty);
    expect(v.calls, isEmpty);
    expect(SqFeedback.log, isEmpty);
  });

  test('Probar sonido / vibración funcionan aunque estén apagados y no los cambian', () async {
    final v = _Vib();
    SqFeedback.vibrator = v;
    SqFeedback.soundOn = false;
    SqFeedback.hapticsOn = false;
    await SqFeedback.testSound();
    await SqFeedback.testVibration();
    expect(player.played, [SqSound.restDone]);
    expect(v.calls, hasLength(1));
    expect(SqFeedback.soundOn || SqFeedback.hapticsOn, isFalse);
  });

  test('los WAV existen y están en pubspec', () {
    final pub = File('pubspec.yaml').readAsStringSync();
    expect(pub, contains('- assets/sounds/'));
    for (final s in SqSound.values) {
      expect(File('assets/sounds/${s.file}').existsSync(), isTrue, reason: s.file);
    }
  });
}
