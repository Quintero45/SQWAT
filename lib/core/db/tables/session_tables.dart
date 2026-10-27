import 'package:drift/drift.dart';

import 'exercise_tables.dart';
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
  BoolColumn get isWarmup => boolean().withDefault(const Constant(false))();
  BoolColumn get isPr => boolean().withDefault(const Constant(false))();

  /// 1RM estimado con Epley, cacheado: kg × (1 + reps / 30).
  RealColumn get e1rm => real().withDefault(const Constant(0))();
  IntColumn get restTakenSec => integer().nullable()();
  IntColumn get supersetGroup => integer().nullable()();
  DateTimeColumn get doneAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Caché de récords por ejercicio (derivable de set_logs).
@DataClassName('PersonalRecord')
class PersonalRecords extends Table {
  TextColumn get exerciseId => text().references(Exercises, #id)();
  RealColumn get bestE1rm => real()();
  RealColumn get bestKg => real()();
  IntColumn get bestReps => integer()();
  TextColumn get setLogId =>
      text().nullable().references(SetLogs, #id, onDelete: KeyAction.setNull)();
  DateTimeColumn get achievedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {exerciseId};
}
