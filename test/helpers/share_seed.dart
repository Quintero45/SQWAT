import 'package:drift/drift.dart' show Value;
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/features/routines/data/routine_repository.dart';
import 'package:sqwat/features/share/domain/share_models.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

/// Datos del Figma (F14-10…15): PIERNA PESADA, martes 27 oct, 52 min, 12.4 t.
final figmaWorkout = WorkoutShareData(
  sessionId: 's1',
  title: 'Pierna pesada',
  date: DateTime(2026, 10, 27, 18),
  minutes: 52,
  volumeKg: 12400,
  sets: 24,
  prCount: 1,
  lines: const [
    ShareLine('Sentadilla', 125, 5),
    ShareLine('Peso muerto rumano', 100, 8),
    ShareLine('Prensa 45°', 220, 10),
  ],
  pr: const SharePr('Sentadilla', 125, 5),
);

const figmaAchievement = AchievementShareData(
  id: 'streak_30',
  title: 'Racha 30',
  description: '30 días sin soltarla.',
  iconName: 'racha',
);

final figmaStreak = StreakShareData(
  days: 12,
  record: 21,
  week: 44,
  grid: [for (var i = 0; i < 21; i++) i < 19],
);

/// Sesión "Pierna pesada" del martes 27 oct (18:00–18:52) con los números del Figma.
Future<String> seedShareSession(AppDatabase db) async {
  final tpl = (await db.routinesDao.allTemplates()).first;
  final ids = await RoutineRepository(db).createFromTemplate(tpl.id);
  await (db.update(db.routines)..where((r) => r.id.equals(ids.first))).write(
    const RoutinesCompanion(name: Value('Pierna pesada')),
  );
  var at = DateTime(2026, 10, 27, 18);
  final w = WorkoutRepository(db, clock: () => at);
  // Una marca previa para que 125×5 sea PR.
  final old = WorkoutRepository(db, clock: () => DateTime(2026, 10, 20, 18));
  final o = await old.start(null);
  await old.logSet(sessionId: o, exerciseId: 'squat_back', setIndex: 0, kg: 120, reps: 5);
  await old.finish(o);
  final s = await w.start(ids.first);
  var i = 0;
  for (final (ex, kg, reps, n) in const [
    ('squat_back', 125.0, 5, 4),
    ('deadlift_romanian', 100.0, 8, 4),
    ('leg_press', 220.0, 10, 3),
  ]) {
    for (var k = 0; k < n; k++) {
      at = at.add(const Duration(minutes: 4));
      await w.logSet(sessionId: s, exerciseId: ex, setIndex: i++, kg: kg, reps: reps);
    }
  }
  at = DateTime(2026, 10, 27, 18, 52);
  await w.finish(s);
  return s;
}

/// Datos del Figma para los estilos F20 (semana 44, 31.900 kg, racha 12).
final figmaStyle = StyleShareData(
  workout: figmaWorkout,
  weekNo: 44,
  weekKg: 31900,
  weekSessions: 4,
  weekGoal: 5,
  dailyKg: const [9800, 0, 12400, 0, 0, 0, 0],
  streakDays: 12,
  month: DateTime(2026, 10),
  monthDays: const {1, 2, 5, 6, 8, 9, 12, 13, 14, 15, 16, 19, 20, 21, 22, 23, 26, 27},
  muscles: const [('cuadriceps', 1), ('gluteos', .7), ('isquios', .45), ('lumbar', .2)],
  achievement: 'Racha 30',
  streakWeeks: 12,
  totalSessions: 50,
  twoWeeks: [for (var i = 0; i < 14; i++) i % 7 != 3],
);
