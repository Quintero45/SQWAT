import 'package:drift/drift.dart';

/// Tablas de la Fase 2 (esquema v4): logros, comodines de racha, peso, medidas,
/// fotos y preferencias de notificaciones.
///
/// Aprenderás (fechas sin zona horaria): los registros "de un día" (peso, medidas,
/// fotos, comodín) guardan la fecha como TEXTO `aaaa-mm-dd` en hora LOCAL. Un
/// `DateTime` en segundos UTC cambiaría de día si viajas o cambia el horario;
/// un texto de calendario no.

/// achievements: el catálogo vive en código; aquí solo el ESTADO de cada logro.
@DataClassName('AchievementRow')
class Achievements extends Table {
  TextColumn get id => text()();
  DateTimeColumn get unlockedAt => dateTime()();

  /// false hasta que se ha mostrado el modal F08-03 (una vez por logro).
  BoolColumn get seen => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// streak_freezes: 1 comodín por mes. `month` = 'aaaa-mm' (PK ⇒ máx. 1 por mes).
@DataClassName('StreakFreeze')
class StreakFreezes extends Table {
  TextColumn get month => text()();

  /// Día que salvó ('aaaa-mm-dd').
  TextColumn get date => text()();

  @override
  Set<Column<Object>> get primaryKey => {month};
}

/// body_weights: un peso por día (registrar otra vez el mismo día lo sustituye).
@DataClassName('BodyWeight')
class BodyWeights extends Table {
  TextColumn get date => text()();
  RealColumn get kg => real()();

  @override
  Set<Column<Object>> get primaryKey => {date};
}

/// measurements: cintura, pecho, brazo, muslo, cadera, cuello… en cm.
@DataClassName('Measurement')
@TableIndex(name: 'idx_measurements_part_date', columns: {#part, #date})
class Measurements extends Table {
  TextColumn get date => text()();
  TextColumn get part => text()();
  RealColumn get cm => real()();

  @override
  Set<Column<Object>> get primaryKey => {part, date};
}

/// progress_photos: el archivo vive en el almacenamiento PRIVADO de la app.
/// `file_name` es relativo a la carpeta `photos/` (así sobrevive a restauraciones).
@DataClassName('ProgressPhoto')
class ProgressPhotos extends Table {
  TextColumn get id => text()();
  TextColumn get date => text()();
  TextColumn get fileName => text()();
  TextColumn get pose => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// notification_prefs (1 fila, docs/03 etapa 4).
@DataClassName('NotificationPrefs')
class NotificationPrefsTable extends Table {
  @override
  String get tableName => 'notification_prefs';

  TextColumn get id => text().withDefault(const Constant('me'))();

  /// few · normal · all · custom
  TextColumn get preset => text().withDefault(const Constant('normal'))();

  /// Tipos activos: reminder, rest, streak, pr, weekly, recovery.
  TextColumn get typesJson =>
      text().withDefault(const Constant('["reminder","rest","streak","pr"]'))();

  /// Días del recordatorio (1 = lunes). Vacío = los días con rutina en el plan.
  TextColumn get reminderDaysJson => text().withDefault(const Constant('[]'))();
  TextColumn get reminderTime => text().withDefault(const Constant('18:30'))();
  BoolColumn get quietEnabled => boolean().withDefault(const Constant(true))();
  TextColumn get quietStart => text().withDefault(const Constant('22:30'))();
  TextColumn get quietEnd => text().withDefault(const Constant('07:00'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
