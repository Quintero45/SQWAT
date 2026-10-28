import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/seed/seed_loader.dart';
import 'package:sqwat/features/stats/data/stats_repository.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

import '../../helpers/test_db.dart';

void main() {
  test('Progreso: sesiones, volumen y mejores marcas desde la BD (1.22)', () async {
    final db = newTestDatabase();
    addTearDown(db.close);
    await SeedLoader(db, () async => File('assets/seed/seed_v1.json').readAsStringSync()).run();
    var clock = DateTime(2026, 10, 26, 18);
    final w = WorkoutRepository(db, clock: () => clock);
    final ex = (await db.select(db.exercises).get()).first.id;
    for (final (day, kg) in [(26, 60.0), (27, 65.0)]) {
      clock = DateTime(2026, 10, day, 18);
      final s = await w.start(null);
      await w.logSet(sessionId: s, exerciseId: ex, setIndex: 0, kg: kg, reps: 5);
      await w.finish(s);
    }
    final stats = await StatsRepository(db, clock: () => DateTime(2026, 10, 27, 20)).load();
    expect(stats.sessionCount, 2);
    expect(stats.streak, 2);
    expect(stats.bestLifts.first.maxKg, 65);
    expect(stats.sessions.last.volumeKg, 325);
    expect(stats.prCount, greaterThan(0));
  });
}
