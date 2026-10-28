import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/db/seed/seed_loader.dart';
import 'package:sqwat/features/share/data/share_repository.dart';
import 'package:sqwat/features/share/domain/share_models.dart';
import 'package:sqwat/features/streak/domain/streak.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

import '../../helpers/share_seed.dart';
import '../../helpers/test_db.dart';

void main() {
  late AppDatabase db;
  late ShareRepository repo;
  setUp(() async {
    db = newTestDatabase();
    await SeedLoader(db, () async => File('assets/seed/seed_v1.json').readAsStringSync()).run();
    repo = ShareRepository(db, WorkoutRepository(db), clock: () => DateTime(2026, 10, 27, 20));
  });
  tearDown(() => db.close());

  test('datos del entreno: como el Figma (52 min, 12 series, mejor serie y PR)', () async {
    final id = await seedShareSession(db);
    final w = await repo.workout(id);
    expect(w.title, 'Pierna pesada');
    expect(w.minutes, 52);
    expect(w.sets, 11);
    expect(w.volumeKg, 4 * (125 * 5 + 100 * 8) + 3 * 220 * 10);
    expect([for (final l in w.lines) (l.kg, l.reps)], [(125.0, 5), (100.0, 8), (220.0, 10)]);
    expect(w.pr?.kg, 125);
    expect(await repo.lastSessionId(), id);
  });

  test('share_prefs recuerda la última elección', () async {
    expect((await repo.prefs()).template, 'poster');
    await repo.savePrefs(
      template: ShareTemplate.stats,
      format: ShareFormat.story,
      showWeight: false,
      background: ShareBg.ink,
    );
    final p = await repo.prefs();
    expect(
      (p.template, p.format, p.showWeight, p.background, p.prBadge),
      ('stats', 'story9x16', false, 'ink', true),
    );
  });

  test('racha: 3 semanas de lunes a domingo que acaban en la actual', () {
    final days = <DayKey, DayStatus>{
      for (var d = 13; d <= 27; d++) DayKey.of(DateTime(2026, 10, d)): DayStatus.trained,
    };
    final s = repo.streak(
      StreakResult(current: 15, best: 21, days: days, newFreezes: const {}, freezeAvailable: true),
    );
    // Lunes 12 oct … domingo 1 nov: 12 no, 13–27 sí, 28–1 aún no.
    expect(s.grid.length, 21);
    expect(s.grid.first, isFalse);
    expect(s.grid.sublist(1, 16).every((b) => b), isTrue);
    expect(s.grid.sublist(16).any((b) => b), isFalse);
    expect(s.week, 44);
    expect(isoWeek(DateTime(2026, 1, 5)), 2);
  });
}
