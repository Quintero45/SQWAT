import 'package:drift/drift.dart' show Value;
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/features/routines/data/routine_repository.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

/// Rutinas Empuje A / Tirón / Pierna (plantilla PPL) → ids en ese orden.
Future<List<String>> seedPpl(AppDatabase db) async {
  final ids = await RoutineRepository(db).createFromTemplate('tpl_ppl_6');
  await (db.update(
    db.routines,
  )..where((r) => r.id.equals(ids.first))).write(const RoutinesCompanion(name: Value('Empuje A')));
  return ids;
}

/// Hace la rutina entera a [start] (series cada 3 min) con [kg] × 8.
Future<void> doRoutine(AppDatabase db, String routineId, DateTime start, {double kg = 60}) async {
  var at = start;
  final w = WorkoutRepository(db, clock: () => at);
  final s = await w.start(routineId);
  final items = await db.routinesDao.itemsOf(routineId);
  var i = 0;
  for (final it in items) {
    for (var k = 0; k < it.item.sets; k++) {
      at = at.add(const Duration(minutes: 3));
      await w.logSet(sessionId: s, exerciseId: it.exercise.id, setIndex: i++, kg: kg, reps: 8);
    }
  }
  await w.finish(s);
}

/// F15-01: empuje el jueves, tirón el viernes, pierna ayer (lunes 26) por la tarde.
Future<List<String>> seedRecovery(AppDatabase db) async {
  final ids = await seedPpl(db);
  await doRoutine(db, ids[0], DateTime(2026, 10, 22, 18));
  await doRoutine(db, ids[1], DateTime(2026, 10, 23, 18));
  await doRoutine(db, ids[2], DateTime(2026, 10, 26, 18));
  return ids;
}

/// F15-03: 4 semanas suaves y luego 3 semanas (con la actual) muy cargadas.
Future<void> seedDeload(AppDatabase db) async {
  final ids = await seedPpl(db);
  final monday = DateTime(2026, 10, 26);
  for (var back = 6; back >= 0; back--) {
    final wk = monday.subtract(Duration(days: 7 * back));
    final heavy = back <= 2;
    await doRoutine(db, ids[back % 3], wk.add(const Duration(hours: 8)), kg: heavy ? 80 : 50);
    if (heavy && back > 0) {
      await doRoutine(db, ids[(back + 1) % 3], wk.add(const Duration(days: 2, hours: 8)), kg: 80);
      await doRoutine(db, ids[(back + 2) % 3], wk.add(const Duration(days: 4, hours: 8)), kg: 80);
    }
  }
  // Semana actual: lunes y hoy martes temprano.
  await doRoutine(db, ids[1], DateTime(2026, 10, 27, 7), kg: 80);
}

/// Sueño de hoy 23:40 → 07:00 (Bien) y energía 4 (como el Figma).
Future<void> seedCheckin(AppDatabase db) async {
  await db
      .into(db.sleepLogs)
      .insert(
        SleepLogsCompanion.insert(
          date: '2026-10-27',
          hours: 7 + 20 / 60,
          quality: 3,
          bedTime: const Value(23 * 60 + 40),
          wakeTime: const Value(7 * 60),
        ),
      );
  await db
      .into(db.energyCheckins)
      .insert(EnergyCheckinsCompanion.insert(date: '2026-10-27', level: 4));
}
