import 'package:drift/drift.dart';

import 'exercise_tables.dart';

@DataClassName('Routine')
class Routines extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get color => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get sourceTemplateId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  /// Borrado suave: permite DESHACER (tarea 1.13).
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('RoutineExercise')
@TableIndex(name: 'idx_routine_exercises_pos', columns: {#routineId, #position})
class RoutineExercises extends Table {
  TextColumn get id => text()();
  TextColumn get routineId => text().references(Routines, #id, onDelete: KeyAction.cascade)();
  TextColumn get exerciseId => text().references(Exercises, #id)();
  IntColumn get position => integer()();
  IntColumn get sets => integer().withDefault(const Constant(3))();
  IntColumn get reps => integer().withDefault(const Constant(10))();
  IntColumn get repMin => integer().nullable()();
  IntColumn get repMax => integer().nullable()();

  /// NULL = usar el último peso registrado.
  RealColumn get weightKg => real().nullable()();
  IntColumn get restSec => integer().withDefault(const Constant(90))();
  IntColumn get supersetGroup => integer().nullable()();
  TextColumn get notes => text().nullable()();

  /// v2 (se usa en Fase 3): sugerir progresión automática para este ejercicio.
  BoolColumn get autoProgress => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Planificador semanal: 1 = lunes … 7 = domingo.
@DataClassName('WeekPlanDay')
class WeekPlanDays extends Table {
  IntColumn get weekday =>
      integer().check(const CustomExpression<bool>('weekday BETWEEN 1 AND 7'))();
  TextColumn get routineId =>
      text().nullable().references(Routines, #id, onDelete: KeyAction.setNull)();
  BoolColumn get isRest => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {weekday};
}

/// Plantillas seed (solo lectura). Usar = copiar a `routines`.
@DataClassName('Template')
class Templates extends Table {
  TextColumn get id => text()();
  TextColumn get nameEs => text()();
  TextColumn get nameEn => text()();
  IntColumn get daysPerWeek => integer()();
  TextColumn get goal => text()();

  /// JSON con las rutinas y ejercicios de la plantilla.
  TextColumn get payloadJson => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
