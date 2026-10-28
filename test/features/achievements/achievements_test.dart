import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/seed/seed_loader.dart';
import 'package:sqwat/features/achievements/data/achievements_repository.dart';
import 'package:sqwat/features/achievements/domain/catalog.dart';
import 'package:sqwat/features/stats/domain/stats.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

import '../../helpers/test_db.dart';

void main() {
  test('catálogo: 40 logros con id único e incluye Figma + aprobados', () {
    final ids = achievementCatalog.map((d) => d.id).toList();
    expect(ids.length, 40);
    expect(ids.toSet().length, ids.length);
    expect(ids.take(9), [
      'streak7',
      'firstpr',
      'vol10',
      'early',
      'streak30',
      'club150',
      's100',
      'double',
      'constant',
    ]);
    expect(ids, containsAll(['first', 'club100', 's10', 's50', 'streak100']));
  });

  test('constante: 4 semanas seguidas con 3 entrenos; un hueco reinicia', () {
    List<SessionStat> weeks(List<int> mondays) => [
      for (final m in mondays)
        for (final d in [0, 2, 4])
          SessionStat(startedAt: DateTime(2026, 9, m + d, 18), volumeKg: 1, sets: 1),
    ];
    final now = DateTime(2026, 11);
    expect(
      evaluateAchievements(AchievementFacts(sessions: weeks([7, 14, 21, 28]), now: now)),
      contains('constant'),
    );
    expect(
      evaluateAchievements(AchievementFacts(sessions: weeks([7, 14, 28]), now: now)),
      isNot(contains('constant')),
    );
  });

  test('relleno al arrancar sin modal; luego un logro nuevo se celebra una vez', () async {
    final db = newTestDatabase();
    await SeedLoader(db, () async => File('assets/seed/seed_v1.json').readAsStringSync()).run();
    final w = WorkoutRepository(db, clock: () => DateTime(2026, 10, 1, 18));
    final s = await w.start(null);
    await w.logSet(sessionId: s, exerciseId: 'squat_back', setIndex: 0, kg: 100, reps: 5);
    await w.finish(s);
    final repo = AchievementsRepository(db, clock: () => DateTime(2026, 10, 2));
    expect(await repo.sync(seen: true), containsAll(['first', 'club100', 'club60']));
    expect(await repo.unseen(), isEmpty);
    final s2 = await w.start(null);
    await w.logSet(sessionId: s2, exerciseId: 'squat_back', setIndex: 0, kg: 50, reps: 5);
    await w.finish(s2);
    expect(await repo.sync(seen: false), ['double']);
    expect((await repo.unseen()).map((d) => d.id), ['double']);
    await repo.markSeen('double');
    expect(await repo.unseen(), isEmpty);
    expect(await repo.sync(seen: false), isEmpty);
    await db.close();
  });
}
