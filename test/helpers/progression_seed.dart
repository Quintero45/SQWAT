import 'package:drift/drift.dart' show Value;
import 'package:sqwat/core/db/app_database.dart';

/// Rutina "Pierna y empuje" con press banca 3×8 a 80 kg y sesiones previas.
/// [history]: reps de cada serie por sesión, la más antigua primero.
Future<void> seedBench(
  AppDatabase db, {
  List<List<int>> history = const [
    [8, 8, 8],
  ],
  double kg = 80,
}) async {
  await db.routinesDao
      .insertRoutineWithItems(RoutinesCompanion.insert(id: 'pe', name: 'Pierna y empuje'), [
        RoutineExercisesCompanion.insert(
          id: 'pe-0',
          routineId: 'pe',
          exerciseId: 'bench_press',
          position: 0,
          sets: const Value(3),
          reps: const Value(8),
          weightKg: Value(kg),
        ),
      ]);
  for (final (i, reps) in history.indexed) {
    final t0 = DateTime(2026, 10, 20 + i * 2, 8);
    final sid = 'hb$i';
    await db.sessionsDao.startSession(
      SessionsCompanion.insert(id: sid, startedAt: t0, routineId: const Value('pe')),
    );
    for (final (j, r) in reps.indexed) {
      await db.sessionsDao.logSet(
        SetLogsCompanion.insert(
          id: 'hb$i-$j',
          sessionId: sid,
          exerciseId: 'bench_press',
          setIndex: j,
          kg: kg,
          reps: r,
          doneAt: t0.add(Duration(minutes: 5 + j * 3)),
        ),
      );
    }
    await db.sessionsDao.finishSession(sid, t0.add(const Duration(minutes: 40)));
  }
}
