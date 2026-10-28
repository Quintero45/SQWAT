import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/utils/clock.dart';

/// Series efectivas por músculo en una semana (F17-09/10).
///
/// Aprenderás: cada serie de trabajo (sin calentamiento) cuenta 1 para cada
/// músculo **principal** del ejercicio. Es la medida de volumen más usada
/// (10+ series/semana por músculo para ganar masa).
class MuscleWeek {
  const MuscleWeek(this.sets);
  final Map<String, int> sets;

  static const high = 10;
  static const mid = 5;

  /// Músculos grandes que vigilamos para el aviso "bajo esta semana".
  static const watch = ['pecho', 'dorsales', 'cuadriceps', 'isquios', 'hombros', 'gluteos'];

  int get total => sets.values.fold(0, (a, b) => a + b);

  List<MapEntry<String, int>> get sorted =>
      sets.entries.where((e) => e.value > 0).toList()..sort((a, b) => b.value.compareTo(a.value));

  /// Rol para colorear el mapa: 10+ Volt, 5–9 verde, <5 sin color.
  Map<String, String> get roles => {
    for (final e in sets.entries)
      if (e.value >= high) e.key: 'primary' else if (e.value >= mid) e.key: 'secondary',
  };

  /// El músculo grande trabajado con menos series (<5) si la semana ya tiene
  /// entreno; los no tocados aún no cuentan (quizá tocan otro día).
  String? get lagging {
    if (total == 0) return null;
    final low = [
      for (final m in watch)
        if (sets[m] ?? 0 case final n when n > 0 && n < mid) m,
    ]..sort((a, b) => sets[a]!.compareTo(sets[b]!));
    return low.firstOrNull;
  }
}

DateTime weekStart(DateTime d) => DateTime(d.year, d.month, d.day - (d.weekday - 1));

class MuscleVolumeRepository {
  MuscleVolumeRepository(this._db);
  final AppDatabase _db;

  Future<MuscleWeek> week(DateTime from) async {
    final to = from.add(const Duration(days: 7));
    final rows = await _db
        .customSelect(
          'SELECT m.muscle, COUNT(*) n FROM set_logs l '
          'JOIN exercise_muscles m ON m.exercise_id = l.exercise_id AND m.role = \'primary\' '
          "WHERE l.set_type != 'warmup' AND l.done_at >= ? AND l.done_at < ? "
          'GROUP BY m.muscle',
          variables: [Variable<DateTime>(from), Variable<DateTime>(to)],
          readsFrom: {_db.setLogs, _db.exerciseMuscles},
        )
        .get();
    return MuscleWeek({for (final r in rows) r.read<String>('muscle'): r.read<int>('n')});
  }
}

final muscleVolumeRepositoryProvider = Provider<MuscleVolumeRepository>(
  (ref) => MuscleVolumeRepository(ref.watch(databaseProvider)),
);

/// 0 = esta semana, 1 = la pasada.
final muscleWeekProvider = StreamProvider.family<MuscleWeek, int>((ref, back) {
  final db = ref.watch(databaseProvider);
  final now = ref.watch(clockProvider)();
  final from = weekStart(now).subtract(Duration(days: 7 * back));
  final repo = ref.watch(muscleVolumeRepositoryProvider);
  return db
      .customSelect('SELECT COUNT(*) c FROM set_logs', readsFrom: {db.setLogs})
      .watch()
      .asyncMap((_) => repo.week(from));
});
