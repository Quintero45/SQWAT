import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../domain/progression.dart';

/// Ajustes de progresión automática (F17-12). JSON en app_meta.
class ProgressionSettings {
  const ProgressionSettings({
    this.enabled = true,
    this.rule = ProgressRule.allReps,
    this.upper = 2.5,
    this.lower = 5,
    this.dumbbell = 2,
    this.deload = true,
  });

  factory ProgressionSettings.fromJson(Map<String, dynamic> j) => ProgressionSettings(
    enabled: j['enabled'] as bool? ?? true,
    rule: j['rule'] == 'rir2' ? ProgressRule.rir2 : ProgressRule.allReps,
    upper: (j['upper'] as num?)?.toDouble() ?? 2.5,
    lower: (j['lower'] as num?)?.toDouble() ?? 5,
    dumbbell: (j['dumbbell'] as num?)?.toDouble() ?? 2,
    deload: j['deload'] as bool? ?? true,
  );

  final bool enabled;
  final ProgressRule rule;
  final double upper;
  final double lower;
  final double dumbbell;
  final bool deload;

  double step(LiftGroup g) => switch (g) {
    LiftGroup.upper => upper,
    LiftGroup.lower => lower,
    LiftGroup.dumbbell => dumbbell,
  };

  Map<String, dynamic> toJson() => {
    'enabled': enabled,
    'rule': rule.name,
    'upper': upper,
    'lower': lower,
    'dumbbell': dumbbell,
    'deload': deload,
  };

  ProgressionSettings copyWith({
    bool? enabled,
    ProgressRule? rule,
    double? upper,
    double? lower,
    double? dumbbell,
    bool? deload,
  }) => ProgressionSettings(
    enabled: enabled ?? this.enabled,
    rule: rule ?? this.rule,
    upper: upper ?? this.upper,
    lower: lower ?? this.lower,
    dumbbell: dumbbell ?? this.dumbbell,
    deload: deload ?? this.deload,
  );
}

class ProgressionSettingsNotifier extends AsyncNotifier<ProgressionSettings> {
  static const key = 'progression.settings';

  @override
  Future<ProgressionSettings> build() async => load(ref);

  static Future<ProgressionSettings> load(Ref ref) async {
    final v = await ref.read(databaseProvider).profileDao.getMeta(key);
    return v == null
        ? const ProgressionSettings()
        : ProgressionSettings.fromJson(jsonDecode(v) as Map<String, dynamic>);
  }

  Future<void> save(ProgressionSettings s) async {
    state = AsyncData(s);
    await ref.read(databaseProvider).profileDao.setMeta(key, jsonEncode(s.toJson()));
  }
}

final progressionSettingsProvider =
    AsyncNotifierProvider<ProgressionSettingsNotifier, ProgressionSettings>(
      ProgressionSettingsNotifier.new,
    );
