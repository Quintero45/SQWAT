import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/utils/clock.dart';
import '../../stats/data/stats_repository.dart';
import '../domain/catalog.dart';

/// Guarda qué logros se han desbloqueado y cuáles faltan por celebrar (F08-03).
class AchievementsRepository {
  AchievementsRepository(this._db, {DateTime Function()? clock}) : _now = clock ?? DateTime.now;

  final AppDatabase _db;
  final DateTime Function() _now;

  /// Evalúa el catálogo y guarda los logros nuevos. Al arrancar se llama con
  /// `seen: true` (relleno silencioso: quien actualiza desde 0.1 no recibe una
  /// lluvia de modales); al terminar una sesión con `seen: false`.
  Future<List<String>> sync({required bool seen}) async {
    final snap = await StatsRepository(_db, clock: _now).load();
    final fresh = <String>[];
    for (final a in snap.achievements) {
      if (!a.unlocked || snap.stored.containsKey(a.id)) continue;
      await _db
          .into(_db.achievements)
          .insert(
            AchievementsCompanion.insert(
              id: a.id,
              unlockedAt: a.unlockedAt ?? _now(),
              seen: Value(seen),
            ),
            mode: InsertMode.insertOrIgnore,
          );
      fresh.add(a.id);
    }
    return fresh;
  }

  /// Logros desbloqueados aún sin modal, en orden de catálogo.
  Future<List<AchievementDef>> unseen() async {
    final ids = {
      for (final r in await (_db.select(
        _db.achievements,
      )..where((a) => a.seen.equals(false))).get())
        r.id,
    };
    return achievementCatalog.where((d) => ids.contains(d.id)).toList();
  }

  Future<void> markSeen(String id) => (_db.update(
    _db.achievements,
  )..where((a) => a.id.equals(id))).write(const AchievementsCompanion(seen: Value(true)));
}

final achievementsRepositoryProvider = Provider<AchievementsRepository>(
  (ref) => AchievementsRepository(ref.watch(databaseProvider), clock: ref.watch(clockProvider)),
);
