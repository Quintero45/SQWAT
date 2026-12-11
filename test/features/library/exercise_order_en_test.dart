import 'dart:ui' show Locale;

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/l10n/locale_resolver.dart';
import 'package:sqwat/features/library/data/exercise_repository.dart';

import '../../helpers/test_db.dart';

void main() {
  final originalLocale = deviceLocale;
  late AppDatabase db;

  setUp(() async {
    db = newTestDatabase();
    // Orden en español: Alfa < Zeta. En inglés: Alpha < Zulu (nombres cruzados a propósito).
    await db.exercisesDao.insertCustom(
      ExercisesCompanion.insert(
        id: 'a',
        nameEs: 'Zeta',
        nameEn: 'Alpha',
        slug: 'zeta alpha',
        type: 'aislado',
        isCustom: const Value(true),
      ),
    );
    await db.exercisesDao.insertCustom(
      ExercisesCompanion.insert(
        id: 'b',
        nameEs: 'Alfa',
        nameEn: 'Zulu',
        slug: 'alfa zulu',
        type: 'aislado',
        isCustom: const Value(true),
      ),
    );
  });

  tearDown(() async {
    deviceLocale = originalLocale;
    await db.close();
  });

  test('en español la biblioteca ordena por nombre en español', () async {
    deviceLocale = () => const Locale('es');
    final repo = ExerciseRepository(db);
    final names = (await repo.watchAll().first).map((e) => e.nameEs).toList();
    expect(names, ['Alfa', 'Zeta']);
  });

  test('en inglés la biblioteca ordena por nombre en inglés', () async {
    deviceLocale = () => const Locale('en');
    final repo = ExerciseRepository(db);
    final names = (await repo.watchAll().first).map((e) => e.nameEn).toList();
    expect(names, ['Alpha', 'Zulu']);
  });
}
