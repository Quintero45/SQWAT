import 'package:drift/drift.dart';

/// user_profile: una sola fila con id 'me'.
@DataClassName('UserProfile')
class UserProfileTable extends Table {
  @override
  String get tableName => 'user_profile';

  TextColumn get id => text().withDefault(const Constant('me'))();
  TextColumn get name => text().nullable()();

  /// fuerza · musculo · constancia · grasa
  TextColumn get goal => text().withDefault(const Constant('constancia'))();

  /// principiante · intermedio · avanzado
  TextColumn get level => text().withDefault(const Constant('principiante'))();
  IntColumn get daysPerWeek => integer().withDefault(const Constant(3))();

  /// v9 (Fase 7C): equipo disponible · gym · mancuernas · casa.
  TextColumn get equipmentProfile => text().withDefault(const Constant('gym'))();

  /// kg · lb (se GUARDA siempre en kg; esto es solo cómo se muestra).
  TextColumn get units => text().withDefault(const Constant('kg'))();
  RealColumn get bodyweightKg => real().nullable()();

  /// v7: perfil rápido F18-01. Todo opcional (null = "prefiero no decir").
  IntColumn get ageYears => integer().nullable()();

  /// hombre · mujer · otro · nd
  TextColumn get gender => text().nullable()();
  RealColumn get heightCm => real().nullable()();

  /// v7: el tutorial F19 ya se vio (se puede repetir desde Ajustes).
  BoolColumn get tutorialDone => boolean().withDefault(const Constant(false))();
  BoolColumn get onboardingDone => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// settings: una sola fila con los valores por defecto del usuario.
@DataClassName('AppSettings')
class SettingsTable extends Table {
  @override
  String get tableName => 'settings';

  TextColumn get id => text().withDefault(const Constant('me'))();
  IntColumn get defaultSets => integer().withDefault(const Constant(3))();
  IntColumn get defaultReps => integer().withDefault(const Constant(10))();
  IntColumn get defaultRestSec => integer().withDefault(const Constant(90))();
  RealColumn get barKg => real().withDefault(const Constant(20))();
  TextColumn get platesJson => text().withDefault(
    const Constant(
      '[{"kg":25,"count":2},{"kg":20,"count":2},{"kg":15,"count":2},'
      '{"kg":10,"count":2},{"kg":5,"count":2},{"kg":2.5,"count":2},{"kg":1.25,"count":2}]',
    ),
  )();
  TextColumn get theme => text().withDefault(const Constant('dark'))();
  TextColumn get locale => text().nullable()();
  IntColumn get streakFreezesMonth => integer().withDefault(const Constant(1))();

  /// v2: mostrar chips de RIR en el logger (opcional, nunca obligatorio).
  BoolColumn get showRir => boolean().withDefault(const Constant(true))();

  /// v2: prellenar la serie con la mejora sugerida (+2,5 kg o +1 rep).
  BoolColumn get suggestProgression => boolean().withDefault(const Constant(true))();

  /// v4: color de acento (volt · lime · cyan · coral) y seguir el tema del sistema.
  TextColumn get accent => text().withDefault(const Constant('volt'))();
  BoolColumn get followSystemTheme => boolean().withDefault(const Constant(false))();

  /// v4: copia automática semanal (domingos 22:00) y datos de la última copia.
  BoolColumn get autoBackup => boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastBackupAt => dateTime().nullable()();
  TextColumn get lastBackupName => text().nullable()();
  IntColumn get lastBackupBytes => integer().nullable()();

  /// v5: progresión automática fuera de planes (F17-12). Regla: all_reps · rir2.
  TextColumn get progressionRule => text().withDefault(const Constant('all_reps'))();
  RealColumn get incUpperKg => real().withDefault(const Constant(2.5))();
  RealColumn get incLowerKg => real().withDefault(const Constant(5))();
  RealColumn get incDumbbellKg => real().withDefault(const Constant(2))();
  BoolColumn get deloadAfterFails => boolean().withDefault(const Constant(true))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// app_meta: clave/valor interno (p. ej. `seed_version`). No lo ve el usuario.
@DataClassName('AppMetaEntry')
class AppMetaTable extends Table {
  @override
  String get tableName => 'app_meta';

  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}
