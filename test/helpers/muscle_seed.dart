import 'package:drift/drift.dart' show Value;
import 'package:sqwat/core/db/app_database.dart';

/// Semana del lunes 26 oct 2026 como el Figma F17-09: pecho 14, cuádriceps 12,
/// dorsales 11, hombros 8, bíceps 6, isquios 3. La semana pasada, la mitad.
Future<void> seedMuscleWeek(AppDatabase db) async {
  const plan = {
    'bench_press': 14,
    'leg_press': 12,
    'lat_pulldown': 11,
    'overhead_press': 8,
    'biceps_curl_bar': 6,
    'leg_curl': 3,
  };
  for (final (w, day) in [(1, 19), (0, 27)]) {
    final t0 = DateTime(2026, 10, day, 8);
    final sid = 'mw$w';
    await db.sessionsDao.startSession(SessionsCompanion.insert(id: sid, startedAt: t0));
    var k = 0;
    for (final e in plan.entries) {
      final n = w == 0 ? e.value : e.value ~/ 2;
      for (var i = 0; i < n; i++) {
        await db.sessionsDao.logSet(
          SetLogsCompanion.insert(
            id: 'mw$w-${k++}',
            sessionId: sid,
            exerciseId: e.key,
            setIndex: i,
            kg: 40,
            reps: 10,
            doneAt: t0.add(Duration(minutes: k)),
          ),
        );
      }
    }
    // Un calentamiento que no cuenta.
    await db.sessionsDao.logSet(
      SetLogsCompanion.insert(
        id: 'mw$w-warm',
        sessionId: sid,
        exerciseId: 'bench_press',
        setIndex: 99,
        kg: 20,
        reps: 10,
        setType: const Value('warmup'),
        doneAt: t0,
      ),
    );
    await db.sessionsDao.finishSession(sid, t0.add(const Duration(minutes: 70)));
  }
}
