import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/app.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/db/db_providers.dart';
import 'package:sqwat/core/db/seed/seed_loader.dart';
import 'package:sqwat/core/utils/clock.dart';
import 'package:sqwat/features/plans/data/plan_seeder.dart';

import 'test_db.dart';

final _seed = File('assets/seed/seed_v1.json').readAsStringSync();

/// Crea una BD en memoria con el seed cargado (y onboarding hecho si se pide).
Future<AppDatabase> seededDb(WidgetTester tester, {bool onboarded = true}) async {
  final db = newTestDatabase();
  await tester.runAsync(() async {
    await SeedLoader(db, () async => _seed).run();
    await PlanSeeder(db).run();
    if (onboarded) {
      await db.profileDao.updateProfile(
        const UserProfileTableCompanion(onboardingDone: Value(true)),
      );
    }
  });
  return db;
}

/// Monta la app completa sobre [db] y navega a [location].
Future<ProviderContainer> pumpSqwat(
  WidgetTester tester,
  AppDatabase db, {
  String? location,
  Size size = const Size(400, 860),
  DateTime? now,
  List<Override> overrides = const [],
}) async {
  await tester.binding.setSurfaceSize(size);
  final container = ProviderContainer(
    overrides: [
      databaseProvider.overrideWithValue(db),
      if (now != null) clockProvider.overrideWithValue(() => now),
      ...overrides,
    ],
  );
  await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const SqwatApp()));
  await settle(tester);
  if (location != null) {
    container.read(routerProvider).go(location);
    await settle(tester);
  }
  return container;
}

/// Desmonta todo y cierra la BD (si no, quedan streams vivos).
Future<void> tearDownApp(WidgetTester tester, ProviderContainer c, AppDatabase db) async {
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpWidget(const SizedBox());
  c.dispose();
  await tester.runAsync(db.close);
  await tester.binding.setSurfaceSize(null);
}

/// Busca un Text ignorando mayúsculas (los chips y tarjetas usan MAYÚSCULAS).
Finder textCi(String s) => find.byWidgetPredicate(
  (w) => w is Text && (w.data ?? w.textSpan?.toPlainText() ?? '').toLowerCase() == s.toLowerCase(),
);

/// Abre Entrenos y elige una sección (Semana, Rutinas, Plantillas, Biblioteca).
Future<void> openWorkoutsSection(WidgetTester t, String section) async {
  await t.tap(textCi(section).last);
  await settle(t);
}
