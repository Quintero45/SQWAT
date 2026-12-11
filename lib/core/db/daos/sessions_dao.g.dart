// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_dao.dart';

// ignore_for_file: type=lint
mixin _$SessionsDaoMixin on DatabaseAccessor<AppDatabase> {
  $RoutinesTable get routines => attachedDatabase.routines;
  $PlansTable get plans => attachedDatabase.plans;
  $PlanWeeksTable get planWeeks => attachedDatabase.planWeeks;
  $PlanSessionsTable get planSessions => attachedDatabase.planSessions;
  $ImportJobsTable get importJobs => attachedDatabase.importJobs;
  $SessionsTable get sessions => attachedDatabase.sessions;
  $ExercisesTable get exercises => attachedDatabase.exercises;
  $SetLogsTable get setLogs => attachedDatabase.setLogs;
  $PersonalRecordsTable get personalRecords => attachedDatabase.personalRecords;
  SessionsDaoManager get managers => SessionsDaoManager(this);
}

class SessionsDaoManager {
  final _$SessionsDaoMixin _db;
  SessionsDaoManager(this._db);
  $$RoutinesTableTableManager get routines =>
      $$RoutinesTableTableManager(_db.attachedDatabase, _db.routines);
  $$PlansTableTableManager get plans =>
      $$PlansTableTableManager(_db.attachedDatabase, _db.plans);
  $$PlanWeeksTableTableManager get planWeeks =>
      $$PlanWeeksTableTableManager(_db.attachedDatabase, _db.planWeeks);
  $$PlanSessionsTableTableManager get planSessions =>
      $$PlanSessionsTableTableManager(_db.attachedDatabase, _db.planSessions);
  $$ImportJobsTableTableManager get importJobs =>
      $$ImportJobsTableTableManager(_db.attachedDatabase, _db.importJobs);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db.attachedDatabase, _db.sessions);
  $$ExercisesTableTableManager get exercises =>
      $$ExercisesTableTableManager(_db.attachedDatabase, _db.exercises);
  $$SetLogsTableTableManager get setLogs =>
      $$SetLogsTableTableManager(_db.attachedDatabase, _db.setLogs);
  $$PersonalRecordsTableTableManager get personalRecords =>
      $$PersonalRecordsTableTableManager(
        _db.attachedDatabase,
        _db.personalRecords,
      );
}
