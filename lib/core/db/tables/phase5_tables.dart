import 'package:drift/drift.dart';

/// Tablas de la Fase 5 (esquema v7): lesiones o molestias (F18-03/04).
///
/// Aprenderás: una fila por zona del cuerpo marcada. Los datos son SOLO locales y
/// orientativos: la app no diagnostica, solo marca ejercicios y sugiere alternativas.

/// injuries: zona (`rodilla_d`, `hombro_i`, `lumbar`…), molestia y si es crónica.
@DataClassName('Injury')
class Injuries extends Table {
  @override
  String get tableName => 'injuries';

  TextColumn get zone => text()();

  /// leve · moderada · fuerte
  TextColumn get severity => text().withDefault(const Constant('leve'))();

  /// true = crónica (+6 semanas) · false = aguda/reciente.
  BoolColumn get chronic => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {zone};
}
