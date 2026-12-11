import 'package:drift/drift.dart';

import 'routine_tables.dart';

/// Tablas de la Fase 3 (esquema v5): planes, modo gimnasio e importaciones.
///
/// Aprenderás (modelado de dominio complejo): un PLAN es una plantilla de varias
/// semanas (plans → plan_weeks → plan_sessions). Una INSCRIPCIÓN
/// (plan_enrollments) es "yo siguiendo ese plan desde tal día". Separar la
/// definición del progreso permite empezar el mismo plan dos veces sin copiarlo.

/// plans: definición del programa. `progression_json` guarda la regla editable:
/// `{"type":"lineal","increment_kg":2.5,"condition":"all_reps","deload_pct":-10,"enabled":true}`.
@DataClassName('Plan')
class Plans extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get weeks => integer()();
  IntColumn get daysPerWeek => integer()();
  TextColumn get progressionJson => text()();
  BoolColumn get isSeed => boolean().withDefault(const Constant(false))();

  /// Etiqueta de la lista F11-01 (p. ej. `popular`). NULL = sin etiqueta.
  TextColumn get tag => text().nullable()();
  IntColumn get position => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// plan_weeks: `idx` empieza en 1. `load_pct` = 100 normal, 90 en descarga.
@DataClassName('PlanWeek')
class PlanWeeks extends Table {
  TextColumn get id => text()();
  TextColumn get planId => text().references(Plans, #id, onDelete: KeyAction.cascade)();
  IntColumn get idx => integer()();
  RealColumn get loadPct => real().withDefault(const Constant(100))();
  BoolColumn get isDeload => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// plan_sessions: qué toca cada día de la semana. `payload_json` describe los
/// ejercicios (`[{"exerciseId","sets","reps","restSec"}]`); `routine_id` se rellena
/// al EMPEZAR PLAN, cuando el plan se convierte en rutinas editables del usuario.
@DataClassName('PlanSession')
class PlanSessions extends Table {
  TextColumn get id => text()();
  TextColumn get planWeekId => text().references(PlanWeeks, #id, onDelete: KeyAction.cascade)();
  IntColumn get weekday =>
      integer().check(const CustomExpression<bool>('weekday BETWEEN 1 AND 7'))();
  TextColumn get name => text()();
  TextColumn get payloadJson => text()();
  TextColumn get routineId =>
      text().nullable().references(Routines, #id, onDelete: KeyAction.setNull)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// plan_enrollments: solo UNA activa (índice único parcial `active = 1`).
@DataClassName('PlanEnrollment')
@TableIndex.sql(
  'CREATE UNIQUE INDEX idx_plan_enrollments_active ON plan_enrollments (active) WHERE active = 1',
)
class PlanEnrollments extends Table {
  TextColumn get id => text()();
  TextColumn get planId => text().references(Plans, #id, onDelete: KeyAction.cascade)();

  /// 'aaaa-mm-dd' local (lunes de la semana 1).
  TextColumn get startDate => text()();
  IntColumn get currentWeek => integer().withDefault(const Constant(1))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  DateTimeColumn get endedAt => dateTime().nullable()();

  /// Planificador anterior (para restaurarlo al abandonar con DESHACER).
  TextColumn get previousPlanJson => text().nullable()();

  /// Última subida aplicada: `{"week":2,"up":3,"kg":2.5}` (banner de F11-03).
  TextColumn get lastProgressJson => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// plan_params (v9, Fase 7C): con qué se generó cada plan (`PlanRequest.toJson`).
/// Tabla aparte para no alterar `plans` (que nace en v5). Sin fila = plan antiguo
/// de lista fija; con fila, el nombre del plan se traduce en la UI.
class PlanParams extends Table {
  TextColumn get planId => text().references(Plans, #id, onDelete: KeyAction.cascade)();
  TextColumn get paramsJson => text()();

  @override
  Set<Column<Object>> get primaryKey => {planId};
}

/// gym_mode_settings (1 fila): defaults de docs/03 y F13-05.
@DataClassName('GymModeSettings')
class GymModeSettingsTable extends Table {
  @override
  String get tableName => 'gym_mode_settings';

  TextColumn get id => text().withDefault(const Constant('me'))();
  BoolColumn get keepScreenOn => boolean().withDefault(const Constant(true))();
  BoolColumn get haptics => boolean().withDefault(const Constant(true))();
  BoolColumn get sound => boolean().withDefault(const Constant(false))();
  BoolColumn get autoLock => boolean().withDefault(const Constant(true))();

  /// right · left
  TextColumn get hand => text().withDefault(const Constant('right'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// import_jobs: cada importación de Strong/Hevy. Las sesiones importadas llevan
/// su `import_job_id` → deshacer por lote = borrar esas sesiones.
@DataClassName('ImportJob')
class ImportJobs extends Table {
  TextColumn get id => text()();

  /// strong · hevy · csv
  TextColumn get source => text()();
  TextColumn get fileName => text()();
  DateTimeColumn get createdAt => dateTime()();

  /// done · undone
  TextColumn get status => text().withDefault(const Constant('done'))();

  /// Mapeo nombre del CSV → id de ejercicio usado.
  TextColumn get mappingJson => text().withDefault(const Constant('{}'))();
  IntColumn get sessions => integer().withDefault(const Constant(0))();
  IntColumn get sets => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
