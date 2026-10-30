import 'package:drift/drift.dart';

/// Tablas de la Fase 4 (esquema v6): compartir, sueño, energía y widgets.
///
/// Aprenderás: preferencias de UNA fila (id fijo 'me') para recordar la última
/// elección del usuario → "valores por defecto inteligentes".

/// share_prefs (1 fila): última plantilla, formato, fondo y si se muestra el peso.
/// Decisión de Miller: el peso se muestra por defecto.
@DataClassName('SharePrefs')
class SharePrefsTable extends Table {
  @override
  String get tableName => 'share_prefs';
  TextColumn get id => text().withDefault(const Constant('me'))();
  TextColumn get template => text().withDefault(const Constant('poster'))();
  TextColumn get format => text().withDefault(const Constant('post4x5'))();
  BoolColumn get showWeight => boolean().withDefault(const Constant(true))();
  TextColumn get background => text().withDefault(const Constant('volt'))();
  BoolColumn get prBadge => boolean().withDefault(const Constant(true))();

  /// v7 (F20-07): color del texto en los PNG transparentes · volt · bone.
  TextColumn get inkColor => text().withDefault(const Constant('volt'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// sleep_logs: un registro por día (fecha local `yyyy-MM-dd` del despertar).
/// `bed_time`/`wake_time` = minutos desde medianoche.
@DataClassName('SleepLog')
class SleepLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get date => text().unique()();
  RealColumn get hours => real()();
  IntColumn get quality =>
      integer().check(const CustomExpression<bool>('quality BETWEEN 1 AND 4'))();
  IntColumn get bedTime => integer().nullable()();
  IntColumn get wakeTime => integer().nullable()();
}

/// energy_checkins: 1 toque al día, nivel 1–5.
@DataClassName('EnergyCheckin')
class EnergyCheckins extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get date => text().unique()();
  IntColumn get level => integer().check(const CustomExpression<bool>('level BETWEEN 1 AND 5'))();
}

/// widget_configs: qué widget de Android hay en cada id (streak2x2, today4x2, week4x4).
@DataClassName('WidgetConfig')
class WidgetConfigs extends Table {
  IntColumn get widgetId => integer()();
  TextColumn get kind => text()();

  @override
  Set<Column<Object>> get primaryKey => {widgetId};
}
