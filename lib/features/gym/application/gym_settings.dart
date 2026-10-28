import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';

/// Ajustes del modo gimnasio (F13-05). Se guardan en app_meta como JSON.
class GymSettings {
  const GymSettings({
    this.screenOn = true,
    this.vibration = true,
    this.sound = false,
    this.autoLock = true,
    this.leftHanded = false,
  });

  factory GymSettings.fromJson(Map<String, dynamic> j) => GymSettings(
    screenOn: j['screenOn'] as bool? ?? true,
    vibration: j['vibration'] as bool? ?? true,
    sound: j['sound'] as bool? ?? false,
    autoLock: j['autoLock'] as bool? ?? true,
    leftHanded: j['left'] as bool? ?? false,
  );

  final bool screenOn;
  final bool vibration;
  final bool sound;
  final bool autoLock;
  final bool leftHanded;

  Map<String, dynamic> toJson() => {
    'screenOn': screenOn,
    'vibration': vibration,
    'sound': sound,
    'autoLock': autoLock,
    'left': leftHanded,
  };

  GymSettings copyWith({
    bool? screenOn,
    bool? vibration,
    bool? sound,
    bool? autoLock,
    bool? leftHanded,
  }) => GymSettings(
    screenOn: screenOn ?? this.screenOn,
    vibration: vibration ?? this.vibration,
    sound: sound ?? this.sound,
    autoLock: autoLock ?? this.autoLock,
    leftHanded: leftHanded ?? this.leftHanded,
  );
}

class GymSettingsNotifier extends AsyncNotifier<GymSettings> {
  static const key = 'gym.settings';

  @override
  Future<GymSettings> build() async {
    final v = await ref.read(databaseProvider).profileDao.getMeta(key);
    return v == null
        ? const GymSettings()
        : GymSettings.fromJson(jsonDecode(v) as Map<String, dynamic>);
  }

  Future<void> save(GymSettings s) async {
    state = AsyncData(s);
    await ref.read(databaseProvider).profileDao.setMeta(key, jsonEncode(s.toJson()));
  }
}

final gymSettingsProvider = AsyncNotifierProvider<GymSettingsNotifier, GymSettings>(
  GymSettingsNotifier.new,
);

/// Pantalla siempre encendida vía canal nativo "sqwat/screen" (FLAG_KEEP_SCREEN_ON).
abstract final class ScreenAwake {
  static const _ch = MethodChannel('sqwat/screen');

  /// Último valor pedido (para tests y para no repetir llamadas).
  static bool on = false;

  static Future<void> set({required bool on}) async {
    ScreenAwake.on = on;
    try {
      await _ch.invokeMethod<void>('keepOn', {'on': on});
    } on MissingPluginException {
      // Tests / plataformas sin el canal.
    } on PlatformException {
      // Nunca rompe el entreno.
    }
  }
}
