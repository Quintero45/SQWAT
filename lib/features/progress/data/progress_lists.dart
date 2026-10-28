import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../stats/data/stats_repository.dart';

/// Un récord por ejercicio (F06-03): la última serie marcada como PR.
typedef PrItem = ({String exerciseId, String name, double kg, int reps, DateTime at});

/// Una sesión terminada para el historial (F06-05).
typedef HistoryItem = ({
  String id,
  String? name,
  DateTime startedAt,
  Duration duration,
  double volumeKg,
  int sets,
  bool hasPr,
});

final prListProvider = FutureProvider.autoDispose<List<PrItem>>((ref) async {
  ref.watch(statsProvider); // se recalcula al guardar series
  final db = ref.watch(databaseProvider);
  final rows = await db
      .customSelect(
        'SELECT l.exercise_id, e.name_es, l.kg, l.reps, MAX(l.done_at) d FROM set_logs l '
        'JOIN exercises e ON e.id = l.exercise_id WHERE l.is_pr = 1 '
        'GROUP BY l.exercise_id ORDER BY d DESC',
        readsFrom: {db.setLogs, db.exercises},
      )
      .get();
  return [
    for (final r in rows)
      (
        exerciseId: r.read<String>('exercise_id'),
        name: r.read<String>('name_es'),
        kg: r.read<double?>('kg') ?? 0,
        reps: r.read<int?>('reps') ?? 0,
        at: db.typeMapping.read(DriftSqlType.dateTime, r.data['d'])!,
      ),
  ];
});

final historyProvider = FutureProvider.autoDispose<List<HistoryItem>>((ref) async {
  ref.watch(statsProvider);
  final db = ref.watch(databaseProvider);
  final rows = await db
      .customSelect(
        'SELECT s.id, r.name, s.started_at, s.ended_at, s.volume_kg, '
        '(SELECT COUNT(*) FROM set_logs l WHERE l.session_id = s.id) n, '
        '(SELECT COUNT(*) FROM set_logs l WHERE l.session_id = s.id AND l.is_pr = 1) p '
        'FROM sessions s LEFT JOIN routines r ON r.id = s.routine_id '
        'WHERE s.ended_at IS NOT NULL ORDER BY s.started_at DESC',
        readsFrom: {db.sessions, db.setLogs, db.routines},
      )
      .get();
  DateTime dt(Object? v) => db.typeMapping.read(DriftSqlType.dateTime, v)!;
  return [
    for (final r in rows)
      (
        id: r.read<String>('id'),
        name: r.read<String?>('name'),
        startedAt: dt(r.data['started_at']),
        duration: dt(r.data['ended_at']).difference(dt(r.data['started_at'])),
        volumeKg: r.read<double>('volume_kg'),
        sets: r.read<int>('n'),
        hasPr: r.read<int>('p') > 0,
      ),
  ];
});

/// Días de descanso planificados (weekday 1–7) para pintar el calendario.
final restWeekdaysProvider = FutureProvider.autoDispose<Set<int>>((ref) async {
  final db = ref.watch(databaseProvider);
  final rows = await db.select(db.weekPlanDays).get();
  return {
    for (final d in rows)
      if (d.isRest) d.weekday,
  };
});
