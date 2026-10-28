import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/session_tables.dart';

part 'sessions_dao.g.dart';

@DriftAccessor(tables: [Sessions, SetLogs, PersonalRecords])
class SessionsDao extends DatabaseAccessor<AppDatabase> with _$SessionsDaoMixin {
  SessionsDao(super.db);

  Future<void> startSession(SessionsCompanion s) => into(sessions).insert(s);

  /// Sesión sin terminar (para "Continuar" tras cerrar la app).
  Future<Session?> activeSession() =>
      (select(sessions)
            ..where((s) => s.endedAt.isNull())
            ..orderBy([(s) => OrderingTerm.desc(s.startedAt)])
            ..limit(1))
          .getSingleOrNull();

  /// Cada serie se guarda al momento (escritura incremental).
  Future<void> logSet(SetLogsCompanion set) => into(setLogs).insert(set);

  Stream<List<SetLog>> watchSets(String sessionId) =>
      (select(setLogs)
            ..where((l) => l.sessionId.equals(sessionId))
            ..orderBy([(l) => OrderingTerm.asc(l.doneAt)]))
          .watch();

  /// Cierra la sesión y cachea el volumen (SUM en SQL, no en Dart).
  Future<double> finishSession(String id, DateTime endedAt) => transaction(() async {
    final vol = (setLogs.kg * setLogs.reps.cast<double>()).sum();
    final q = selectOnly(setLogs)
      ..addColumns([vol])
      ..where(setLogs.sessionId.equals(id) & setLogs.setType.equals('warmup').not());
    final volume = (await q.getSingle()).read(vol) ?? 0;
    await (update(sessions)..where((s) => s.id.equals(id))).write(
      SessionsCompanion(endedAt: Value(endedAt), volumeKg: Value(volume)),
    );
    return volume;
  });

  Future<List<PersonalRecord>> recordsFor(String exerciseId) =>
      (select(personalRecords)..where((r) => r.exerciseId.equals(exerciseId))).get();

  Future<void> upsertRecord(PersonalRecordsCompanion r) =>
      into(personalRecords).insertOnConflictUpdate(r);
}
