// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routines_dao.dart';

// ignore_for_file: type=lint
mixin _$RoutinesDaoMixin on DatabaseAccessor<AppDatabase> {
  $RoutinesTable get routines => attachedDatabase.routines;
  $ExercisesTable get exercises => attachedDatabase.exercises;
  $RoutineExercisesTable get routineExercises =>
      attachedDatabase.routineExercises;
  $WeekPlanDaysTable get weekPlanDays => attachedDatabase.weekPlanDays;
  $TemplatesTable get templates => attachedDatabase.templates;
  RoutinesDaoManager get managers => RoutinesDaoManager(this);
}

class RoutinesDaoManager {
  final _$RoutinesDaoMixin _db;
  RoutinesDaoManager(this._db);
  $$RoutinesTableTableManager get routines =>
      $$RoutinesTableTableManager(_db.attachedDatabase, _db.routines);
  $$ExercisesTableTableManager get exercises =>
      $$ExercisesTableTableManager(_db.attachedDatabase, _db.exercises);
  $$RoutineExercisesTableTableManager get routineExercises =>
      $$RoutineExercisesTableTableManager(
        _db.attachedDatabase,
        _db.routineExercises,
      );
  $$WeekPlanDaysTableTableManager get weekPlanDays =>
      $$WeekPlanDaysTableTableManager(_db.attachedDatabase, _db.weekPlanDays);
  $$TemplatesTableTableManager get templates =>
      $$TemplatesTableTableManager(_db.attachedDatabase, _db.templates);
}
