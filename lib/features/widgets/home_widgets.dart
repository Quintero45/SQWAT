import 'dart:async';
import 'dart:convert';
import 'dart:io' show Platform;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';

import '../../core/db/app_database.dart';
import '../../core/db/db_providers.dart';
import '../../l10n/gen/app_localizations.dart';
import '../onboarding/data/profile_repository.dart';
import '../routines/data/routine_repository.dart';
import '../stats/data/stats_repository.dart';
import '../workout/data/workout_repository.dart';

/// Datos que pintan los widgets de Android (F16-01). Todo se queda en el teléfono.
///
/// Aprenderás:
/// - Un widget de inicio NO ejecuta Flutter: Android pinta vistas nativas (RemoteViews)
///   con un JSON que la app deja en SharedPreferences (paquete home_widget).
/// - Por eso el JSON lleva el plan de los 7 días: a medianoche el widget elige el día
///   nuevo sin abrir la app.
@immutable
class WidgetPayload {
  const WidgetPayload(this.json);
  final Map<String, Object?> json;

  static String _ymd(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  static String _t(double kg) => (kg / 1000).toStringAsFixed(1);

  factory WidgetPayload.build({
    required DateTime now,
    required AppLocalizations l,
    required int streak,
    List<int> streakAhead = const [],
    required Set<int> trained,
    required List<double> daily,
    required double weekKg,
    required double prevWeekKg,
    required int target,
    required List<WeekPlanDay> plan,
    required List<({Routine routine, int exerciseCount, int totalSets})> routines,
    Session? active,
    int activeSets = 0,
  }) {
    final monday = DateTime(now.year, now.month, now.day).subtract(Duration(days: now.weekday - 1));
    final delta = prevWeekKg <= 0 ? '' : ((weekKg - prevWeekKg) / prevWeekKg * 100).round();
    final deltaText = delta == '' ? '' : '${(delta as int) >= 0 ? '+' : ''}$delta%';
    return WidgetPayload({
      'v': 1,
      'streak': streak,
      // Racha por fecha (hoy…+7) si no se entrena: el widget la elige a medianoche.
      'streakBy': {
        for (final (k, v) in streakAhead.indexed)
          _ymd(DateTime(now.year, now.month, now.day + k)): v,
      },
      'monday': _ymd(monday),
      'target': target,
      'trained': (trained.toList()..sort()),
      'daily': daily,
      'volText': deltaText.isEmpty ? '${_t(weekKg)} t' : l.widgetVolume(_t(weekKg), deltaText),
      'plan': [
        for (final d in plan)
          {
            'wd': d.weekday,
            'rest': d.isRest,
            ...?switch (routines.where((r) => r.routine.id == d.routineId).firstOrNull) {
              final r? => {
                'id': r.routine.id,
                'name': r.routine.name.toUpperCase(),
                'meta': l.widgetMeta(r.exerciseCount, (r.totalSets * 130 / 60).round()),
              },
              null => null,
            },
          },
      ],
      // Sin plan para un día, la pantalla Hoy propone la primera rutina: el widget igual.
      if (routines.isNotEmpty)
        'fallback': {
          'id': routines.first.routine.id,
          'name': routines.first.routine.name.toUpperCase(),
          'meta': l.widgetMeta(
            routines.first.exerciseCount,
            (routines.first.totalSets * 130 / 60).round(),
          ),
        },
      'active': active?.id ?? '',
      if (active != null) ...{
        'activeName':
            (routines.where((r) => r.routine.id == active.routineId).firstOrNull?.routine.name ??
                    l.widgetContinue)
                .toUpperCase(),
        'activeMeta': l.widgetActiveMeta(now.difference(active.startedAt).inMinutes, activeSets),
        'continue': l.widgetContinue,
      },
    });
  }
}

/// Sincroniza los widgets cuando cambian racha, plan, rutinas o el entreno activo.
final homeWidgetSyncProvider = Provider<void>((ref) {
  if (kIsWeb || !Platform.isAndroid) return;
  Timer? debounce;
  void push() {
    debounce?.cancel();
    debounce = Timer(const Duration(milliseconds: 600), () => unawaited(_push(ref)));
  }

  ref.listen(statsProvider, (_, _) => push());
  ref.listen(weekPlanProvider, (_, _) => push());
  ref.listen(routineSummariesProvider, (_, _) => push());
  ref.listen(activeSessionProvider, (_, _) => push());
  ref.onDispose(() => debounce?.cancel());
  push();
});

const _link = MethodChannel('sqwat/link');

Future<void> _push(Ref ref) async {
  try {
    final stats = ref.read(statsProvider).value;
    final plan = ref.read(weekPlanProvider).value;
    final routines = ref.read(routineSummariesProvider).value;
    if (stats == null || plan == null || routines == null) return;
    final active = ref.read(activeSessionProvider).value;
    final target = ref.read(profileProvider).value?.daysPerWeek ?? 4;
    final p = WidgetPayload.build(
      now: DateTime.now(),
      l: lookupAppLocalizations(const Locale('es')),
      streak: stats.streak,
      streakAhead: stats.streakAhead,
      trained: stats.trainedThisWeek,
      daily: stats.dailyVolume,
      weekKg: stats.weekVolumeKg,
      prevWeekKg: stats.prevWeekVolumeKg,
      target: target,
      plan: plan,
      routines: routines,
      active: active,
    );
    await HomeWidget.saveWidgetData<String>('sq_widget', jsonEncode(p.json));
    await _link.invokeMethod<bool>('refreshWidgets');
    await _saveConfigs(ref.read(databaseProvider));
  } catch (e) {
    debugPrint('widgets: $e');
  }
}

/// widget_configs: qué widget hay en cada id (para depurar y para la copia de seguridad).
Future<void> _saveConfigs(AppDatabase db) async {
  final installed = await HomeWidget.getInstalledWidgets();
  final rows = [
    for (final w in installed)
      if (w.androidWidgetId != null)
        WidgetConfigsCompanion.insert(
          widgetId: Value(w.androidWidgetId!),
          kind: switch (w.androidClassName ?? '') {
            final c when c.endsWith('StreakWidget') => 'streak2x2',
            final c when c.endsWith('TodayWidget') => 'today4x2',
            _ => 'week4x4',
          },
        ),
  ];
  await db.transaction(() async {
    await db.delete(db.widgetConfigs).go();
    for (final r in rows) {
      await db.into(db.widgetConfigs).insertOnConflictUpdate(r);
    }
  });
}
