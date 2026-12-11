import 'dart:io';
import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/db/seed/seed_loader.dart';
import 'package:sqwat/core/l10n/locale_resolver.dart';
import 'package:sqwat/features/plans/data/plan_library.dart';
import 'package:sqwat/features/plans/data/plan_repository.dart';
import 'package:sqwat/features/plans/data/plan_seeder.dart';
import 'package:sqwat/features/plans/domain/plan_builder.dart';
import 'package:sqwat/features/plans/presentation/plan_labels.dart';
import 'package:sqwat/features/plans/presentation/plans_pages.dart';
import 'package:sqwat/l10n/gen/app_localizations.dart';

import '../../helpers/test_db.dart';

/// Fase 8 + 7C: los nombres de plan y de día NO se guardan traducidos; salen en el idioma
/// del teléfono en cada pantalla (y las rutinas se nombran en el idioma del momento).
void main() {
  late AppDatabase db;
  final es = lookupAppLocalizations(const Locale('es'));
  final en = lookupAppLocalizations(const Locale('en'));

  setUpAll(configureTestSqlite);
  setUp(() async {
    db = newTestDatabase();
    await SeedLoader(db, () async => File('assets/seed/seed_v1.json').readAsStringSync()).run();
    await PlanSeeder(db).run();
  });
  tearDown(() {
    deviceLocale = () => const Locale('es');
    return db.close();
  });

  test('día y plan del catálogo se traducen', () async {
    expect(planDayLabel(es, 'upper_a'), 'Torso A');
    expect(planDayLabel(en, 'upper_a'), 'Upper A');
    final plan = await (db.select(
      db.plans,
    )..where((p) => p.id.equals('upper_lower_4'))).getSingle();
    expect(planDisplayName(es, plan), isNot(planDisplayName(en, plan)));
    expect(planDisplayName(en, plan), isNot(contains('Torso')));
  });

  test('el plan propio guardado en español se muestra en inglés con otro idioma', () async {
    final gen = PlanBuilder(
      await loadExerciseMetas(db),
    ).build(const PlanRequest(goal: 'fuerza', level: 'intermedio'));
    final repo = PlanRepository(db);
    final id = await repo.saveGenerated(gen, name: es.planMineName(3));
    final stored = await (db.select(db.plans)..where((p) => p.id.equals(id))).getSingle();
    expect(stored.name, 'Mi plan 3 días');
    expect(planDisplayName(en, stored), 'My plan 3 days');
    final names = (await db.select(db.planSessions).get()).map((s) => s.name);
    expect(names, everyElement(matches(RegExp(r'^[a-z_0-9]+$')))); // claves, no texto
  });

  test('las rutinas al inscribirse se nombran en el idioma actual', () async {
    deviceLocale = () => const Locale('en');
    final repo = PlanRepository(db, clock: DateTime.now);
    await repo.enroll('upper_lower_4');
    final names = (await db.select(db.routines).get()).map((r) => r.name);
    expect(names, contains('Upper A'));
  });
}
