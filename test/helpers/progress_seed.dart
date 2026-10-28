import 'package:drift/drift.dart' show Value;
import 'package:sqwat/core/db/app_database.dart';

/// Tres sesiones terminadas en octubre 2026 con un PR cada una (Progreso F06).
Future<void> seedProgress(AppDatabase db) async {
  final ex = (await db.select(db.exercises).get()).take(3).toList();
  await db.into(db.routines).insert(RoutinesCompanion.insert(id: 'rp', name: 'Pierna pesada'));
  for (final (i, day) in [20, 24, 27].indexed) {
    final t0 = DateTime(2026, 10, day, 8);
    final sid = 'ps$i';
    await db.sessionsDao.startSession(
      SessionsCompanion.insert(id: sid, startedAt: t0, routineId: const Value('rp')),
    );
    final e = ex[i % ex.length];
    final kg = 100.0 + i * 10;
    await db.sessionsDao.logSet(
      SetLogsCompanion.insert(
        id: 'pl$i',
        sessionId: sid,
        exerciseId: e.id,
        setIndex: 0,
        kg: kg,
        reps: 5,
        isPr: const Value(true),
        doneAt: t0.add(const Duration(minutes: 10)),
      ),
    );
    if (i > 0) {
      // Misma serie principal cada sesión → la gráfica "mejor serie" tiene línea.
      await db.sessionsDao.logSet(
        SetLogsCompanion.insert(
          id: 'pm$i',
          sessionId: sid,
          exerciseId: ex[0].id,
          setIndex: 1,
          kg: 100.0 + i * 12.5,
          reps: 5,
          doneAt: t0.add(const Duration(minutes: 20)),
        ),
      );
    }
    await db
        .into(db.personalRecords)
        .insert(
          PersonalRecordsCompanion.insert(
            id: 'pr$i',
            exerciseId: e.id,
            kind: 'max_kg',
            value: kg,
            achievedAt: t0,
          ),
        );
    await db.sessionsDao.finishSession(sid, t0.add(const Duration(minutes: 52)));
  }
}
