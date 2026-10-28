import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../domain/body_math.dart';

/// Partes que se miden en F07-02, en el orden de la rejilla.
const bodyParts = ['cintura', 'pecho', 'brazo', 'muslo', 'cadera', 'cuello'];

/// Una medición por fecha: parte → cm.
typedef MeasureDay = ({DateTime date, Map<String, double> cm});

class BodyRepository {
  BodyRepository(this._db);
  final AppDatabase _db;

  Stream<List<WeighIn>> watchWeights() =>
      (_db.select(_db.bodyWeights)..orderBy([(w) => OrderingTerm.asc(w.date)])).watch().map(
        (rows) => [for (final r in rows) (date: parseYmd(r.date), kg: r.kg)],
      );

  /// Un registro por día: volver a pesarse el mismo día lo sustituye.
  Future<void> addWeight(DateTime day, double kg) => _db
      .into(_db.bodyWeights)
      .insertOnConflictUpdate(BodyWeightsCompanion.insert(date: ymd(day), kg: kg));

  Future<void> deleteWeight(DateTime day) =>
      (_db.delete(_db.bodyWeights)..where((w) => w.date.equals(ymd(day)))).go();

  Stream<List<MeasureDay>> watchMeasurements() =>
      (_db.select(_db.measurements)..orderBy([(m) => OrderingTerm.asc(m.date)])).watch().map((
        rows,
      ) {
        final by = <String, Map<String, double>>{};
        for (final r in rows) {
          (by[r.date] ??= {})[r.part] = r.cm;
        }
        return [for (final e in by.entries) (date: parseYmd(e.key), cm: e.value)];
      });

  Future<void> addMeasurements(DateTime day, Map<String, double> cm) => _db.batch((b) {
    for (final e in cm.entries) {
      b.insert(
        _db.measurements,
        MeasurementsCompanion.insert(date: ymd(day), part: e.key, cm: e.value),
        mode: InsertMode.insertOrReplace,
      );
    }
  });
}

final bodyRepositoryProvider = Provider<BodyRepository>(
  (ref) => BodyRepository(ref.watch(databaseProvider)),
);

final weightsProvider = StreamProvider<List<WeighIn>>(
  (ref) => ref.watch(bodyRepositoryProvider).watchWeights(),
);

final measurementsProvider = StreamProvider<List<MeasureDay>>(
  (ref) => ref.watch(bodyRepositoryProvider).watchMeasurements(),
);
