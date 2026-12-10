import 'package:drift/drift.dart';
import 'package:flutter/widgets.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/seed/seed_loader.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../domain/plan_builder.dart';
import '../domain/plan_catalog.dart';
import '../presentation/plan_labels.dart';
import 'plan_library.dart';

/// Fase 7C · Genera el catálogo de planes con la biblioteca real.
///
/// Idempotente: solo trabaja si cambió el catálogo o el seed. Un plan que el
/// usuario ya empezó alguna vez (tiene inscripción) NO se toca; el resto se
/// regenera. Los planes seed antiguos que ya no están en el catálogo y nadie
/// empezó se borran.
class PlanSeeder {
  PlanSeeder(this._db, {AppLocalizations? l10n})
    : _l = l10n ?? lookupAppLocalizations(const Locale('es'));
  final AppDatabase _db;
  final AppLocalizations _l;

  static const metaKey = 'plan_catalog';

  Future<void> run() => _db.transaction(() async {
    final seed = await _db.profileDao.getMeta(SeedLoader.metaKey) ?? '0';
    final stamp = '$planCatalogVersion:$seed';
    final have = {for (final p in await _db.select(_db.plans).get()) p.id: p};
    final catalogIds = {for (final c in planCatalog) c.id};
    if (await _db.profileDao.getMeta(metaKey) == stamp &&
        have.keys.toSet().containsAll(catalogIds)) {
      return;
    }
    final metas = await loadExerciseMetas(_db);
    if (metas.isEmpty) return; // sin biblioteca todavía (el seed corre antes)
    final enrolled = {for (final e in await _db.select(_db.planEnrollments).get()) e.planId};
    for (final p in have.values) {
      if (p.isSeed && !catalogIds.contains(p.id) && !enrolled.contains(p.id)) {
        await (_db.delete(_db.plans)..where((x) => x.id.equals(p.id))).go();
      }
    }
    final builder = PlanBuilder(metas);
    for (final (pos, c) in planCatalog.indexed) {
      if (enrolled.contains(c.id) && have.containsKey(c.id)) {
        // Empezado: se queda como está; solo se recoloca en la lista.
        await (_db.update(_db.plans)..where((x) => x.id.equals(c.id))).write(
          PlansCompanion(position: Value(pos), tag: Value(c.tag)),
        );
        continue;
      }
      await (_db.delete(_db.plans)..where((x) => x.id.equals(c.id))).go();
      await writeGeneratedPlan(
        _db,
        id: c.id,
        name: planCatalogName(_l, c.id) ?? c.id,
        plan: builder.build(c.request),
        dayLabel: (k) => planDayLabel(_l, k),
        isSeed: true,
        tag: c.tag,
        position: pos,
      );
    }
    await _db.profileDao.setMeta(metaKey, stamp);
  });
}

/// Peticiones del catálogo (útil para tests y para la pantalla «Tu plan»).
PlanRequest? catalogRequest(String id) => planCatalog.where((c) => c.id == id).firstOrNull?.request;
