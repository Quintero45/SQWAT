import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../domain/plan_models.dart';
import '../domain/seed_plans.dart';

/// Copia los planes seed a la BD si faltan. Idempotente: no pisa un plan seed
/// que el usuario ya editó (progresión) ni sus inscripciones.
class PlanSeeder {
  PlanSeeder(this._db);
  final AppDatabase _db;

  Future<void> run() => _db.transaction(() async {
    final have = {for (final p in await _db.select(_db.plans).get()) p.id};
    for (final (pos, p) in seedPlans.indexed) {
      if (have.contains(p.id)) continue;
      await _db
          .into(_db.plans)
          .insert(
            PlansCompanion.insert(
              id: p.id,
              name: p.name,
              weeks: p.weeks,
              daysPerWeek: p.days.length,
              progressionJson: const PlanProgression().toJson(),
              isSeed: const Value(true),
              tag: Value(p.tag),
              position: Value(pos),
            ),
          );
      for (var w = 1; w <= p.weeks; w++) {
        final deload = p.deloadWeeks.contains(w);
        final wid = '${p.id}:w$w';
        await _db
            .into(_db.planWeeks)
            .insert(
              PlanWeeksCompanion.insert(
                id: wid,
                planId: p.id,
                idx: w,
                loadPct: Value(deload ? 90 : 100),
                isDeload: Value(deload),
              ),
            );
        for (final MapEntry(key: wd, value: (name, items)) in p.days.entries) {
          await _db
              .into(_db.planSessions)
              .insert(
                PlanSessionsCompanion.insert(
                  id: '$wid:d$wd',
                  planWeekId: wid,
                  weekday: wd,
                  name: name,
                  payloadJson: PlanItem.listToJson(items),
                ),
              );
        }
      }
    }
  });
}
