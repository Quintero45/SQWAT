import 'package:drift/drift.dart';

import 'exercise_tables.dart';
import 'phase3_tables.dart';
import 'routine_tables.dart';

@DataClassName('Session')
@TableIndex(name: 'idx_sessions_started', columns: {#startedAt})
class Sessions extends Table {
  TextColumn get id => text()();
  TextColumn get routineId =>
      text().nullable().references(Routines, #id, onDelete: KeyAction.setNull)();
  DateTimeColumn get startedAt => dateTime()();

  /// NULL = sesión en curso (permite "Continuar" si cierras la app).
  DateTimeColumn get endedAt => dateTime().nullable()();
  TextColumn get notes => text().nullable()();

  /// Volumen total cacheado al terminar (kg × reps).
  RealColumn get volumeKg => real().withDefault(const Constant(0))();
  BoolColumn get gymMode => boolean().withDefault(const Constant(false))();

  /// v5: sesión de un plan (para saber la semana y aplicar la descarga).
  TextColumn get planSessionId =>
      text().nullable().references(PlanSessions, #id, onDelete: KeyAction.setNull)();

  /// v5: sesión importada de Strong/Hevy (deshacer por lote).
  TextColumn get importJobId =>
      text().nullable().references(ImportJobs, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('SetLog')
@TableIndex(name: 'idx_set_logs_exercise_done', columns: {#exerciseId, #doneAt})
@TableIndex(name: 'idx_set_logs_session', columns: {#sessionId})
class SetLogs extends Table {
  TextColumn get id => text()();
  TextColumn get sessionId => text().references(Sessions, #id, onDelete: KeyAction.cascade)();

  /// Nunca CASCADE desde exercises: el historial no se borra (docs/03 §2).
  TextColumn get exerciseId => text().references(Exercises, #id)();
  IntColumn get setIndex => integer()();
  RealColumn get kg => real()();
  IntColumn get reps => integer()();
  IntColumn get seconds => integer().nullable()();
  RealColumn get rpe => real().nullable()();

  /// normal · warmup · failure · drop (v2: sustituye a `is_warmup`).
  /// El calentamiento NO cuenta para volumen ni récords (docs/03).
  TextColumn get setType => text().withDefault(const Constant('normal'))();

  /// Repeticiones en reserva, opcional: 0, 1, 2 o 3 (= "3+"). NULL = no lo anotaste.
  IntColumn get rir => integer().nullable()();

  /// Fase 3 (cambiar ejercicio en mitad de la sesión). Ya existe para no migrar luego.
  TextColumn get swappedFromExerciseId => text().nullable()();
  BoolColumn get isPr => boolean().withDefault(const Constant(false))();

  /// 1RM estimado con Epley, cacheado: kg × (1 + reps / 30).
  RealColumn get e1rm => real().withDefault(const Constant(0))();
  IntColumn get restTakenSec => integer().nullable()();
  IntColumn get supersetGroup => integer().nullable()();
  DateTimeColumn get doneAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Récords por ejercicio y TIPO (v2): e1rm · max_kg · reps_at_kg.
/// Es una caché: se puede reconstruir desde set_logs (excluye calentamiento).
@DataClassName('PersonalRecord')
class PersonalRecords extends Table {
  TextColumn get id => text()();
  TextColumn get exerciseId => text().references(Exercises, #id)();

  /// e1rm · max_kg · reps_at_kg
  TextColumn get kind => text()();
  RealColumn get value => real()();

  /// Solo para `reps_at_kg` (récord de repeticiones con ese peso).
  RealColumn get kg => real().nullable()();
  TextColumn get setLogId =>
      text().nullable().references(SetLogs, #id, onDelete: KeyAction.setNull)();
  DateTimeColumn get achievedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {exerciseId, kind, kg},
  ];
}
