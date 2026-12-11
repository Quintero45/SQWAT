import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/l10n/locale_resolver.dart';
import '../domain/injury_rules.dart';

/// Lesiones o molestias (tabla `injuries`, v7). Datos SOLO locales.
class InjuryRepository {
  InjuryRepository(this._db);

  final AppDatabase _db;

  Stream<List<InjuryMark>> watch() => _db
      .select(_db.injuries)
      .watch()
      .map(
        (rows) => [
          for (final r in rows) InjuryMark(zone: r.zone, severity: r.severity, chronic: r.chronic),
        ]..sort((a, b) => injuryZones.indexOf(a.zone).compareTo(injuryZones.indexOf(b.zone))),
      );

  Future<void> save(InjuryMark m) => _db
      .into(_db.injuries)
      .insertOnConflictUpdate(
        InjuriesCompanion.insert(
          zone: m.zone,
          severity: Value(m.severity),
          chronic: Value(m.chronic),
        ),
      );

  Future<void> remove(String zone) =>
      (_db.delete(_db.injuries)..where((t) => t.zone.equals(zone))).go();

  /// Reemplaza todas (onboarding o "Ninguna").
  Future<void> replaceAll(List<InjuryMark> marks) => _db.transaction(() async {
    await _db.delete(_db.injuries).go();
    for (final m in marks) {
      await save(m);
    }
  });

  Future<Map<String, String>> names() async => {
    for (final e in await _db.select(_db.exercises).get()) e.id: localizedName(e.nameEs, e.nameEn),
  };

  /// id → músculos principales ordenados por %: base de las alternativas.
  Future<Map<String, List<String>>> primaries() async {
    final ex = {
      for (final e in await (_db.select(_db.exercises)..where((t) => t.deletedAt.isNull())).get())
        e.id,
    };
    final rows =
        await (_db.select(_db.exerciseMuscles)
              ..where((t) => t.role.equals('primary'))
              ..orderBy([(t) => OrderingTerm.desc(t.pct)]))
            .get();
    final out = <String, List<String>>{};
    for (final r in rows) {
      if (ex.contains(r.exerciseId)) (out[r.exerciseId] ??= []).add(r.muscle);
    }
    return out;
  }
}

final injuryRepositoryProvider = Provider<InjuryRepository>(
  (ref) => InjuryRepository(ref.watch(databaseProvider)),
);

final injuriesProvider = StreamProvider<List<InjuryMark>>(
  (ref) => ref.watch(injuryRepositoryProvider).watch(),
);

final exercisePrimariesProvider = FutureProvider<Map<String, List<String>>>(
  (ref) => ref.watch(injuryRepositoryProvider).primaries(),
);

final exerciseNamesProvider = FutureProvider<Map<String, String>>(
  (ref) => ref.watch(injuryRepositoryProvider).names(),
);
