import 'package:drift/drift.dart';

import '../converters.dart';

@DataClassName('Exercise')
@TableIndex(name: 'idx_exercises_favorite', columns: {#isFavorite})
class Exercises extends Table {
  /// Seed: slug estable (`squat_back`). Personalizado: UUID.
  TextColumn get id => text()();
  TextColumn get nameEs => text()();
  TextColumn get nameEn => text()();

  /// Nombre normalizado sin acentos para buscar ("press banca" encuentra "Press de banca").
  TextColumn get slug => text().unique()();

  /// compuesto · aislado
  TextColumn get type => text()();

  /// peso_reps · reps · tiempo
  TextColumn get logType => text().withDefault(const Constant('peso_reps'))();
  TextColumn get equipmentJson =>
      text().map(const StringListConverter()).withDefault(const Constant('[]'))();
  IntColumn get difficulty => integer().withDefault(const Constant(2))();
  BoolColumn get isCustom => boolean().withDefault(const Constant(false))();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  IntColumn get contentVersion => integer().withDefault(const Constant(1))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  /// v9 (Fase 7C): patrón de movimiento (`sentadilla`, `empuje_h`…). null = sin
  /// etiquetar (p. ej. ejercicios propios): el generador de planes no lo usa.
  TextColumn get pattern => text().nullable()();

  /// v9: 1 = básico · 2 = variante habitual · 3 = accesorio (dentro del patrón).
  IntColumn get rank => integer().withDefault(const Constant(3))();

  /// v9: principiante · intermedio · avanzado (del seed). El generador filtra por
  /// esto; `difficulty` queda solo como dato de la ficha.
  TextColumn get level => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Ficha completa (1:1 con exercises). Solo algunos ejercicios la tienen.
@DataClassName('ExerciseContent')
class ExerciseContents extends Table {
  @override
  String get tableName => 'exercise_content';

  TextColumn get exerciseId => text().references(Exercises, #id, onDelete: KeyAction.cascade)();
  TextColumn get descriptionEs => text()();
  TextColumn get descriptionEn => text().nullable()();
  TextColumn get purposeEs => text()();
  TextColumn get purposeEn => text().nullable()();

  /// JSON: lista de pasos (cues) en español.
  TextColumn get stepsJson => text().map(const StringListConverter())();
  TextColumn get benefitsJson => text().map(const StringListConverter())();

  /// JSON: `[{title, highlight:[parte], callout}]`. Se decodifica en el repositorio.
  TextColumn get mistakesJson => text()();

  /// JSON: `[{index, caption, asset}]` (4 fotogramas de la demo, F05-06).
  TextColumn get demoFramesJson => text().withDefault(const Constant('[]'))();

  /// Consejo de respiración (v3).
  TextColumn get breathingEs => text().nullable()();
  TextColumn get videoUrl => text().nullable()();

  /// Ficha ampliada (v8, Fase 7D): JSON con `suits`, `adjust`, `cautions`
  /// (zona → texto) y `variants`. null = ficha sin ampliar.
  TextColumn get extrasJson => text().nullable()();

  /// Ficha en inglés (v9, seed v7): JSON con las mismas claves que la ficha en español
  /// (description, purpose, steps, benefits, mistakes, breathing, frames, suits, adjust,
  /// cautions, variants). null = sin traducir → se muestra el español.
  TextColumn get contentEnJson => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {exerciseId};
}

/// Relación N:M ejercicio ↔ músculo, con rol y porcentaje.
@DataClassName('ExerciseMuscle')
@TableIndex(name: 'idx_exercise_muscles_muscle', columns: {#muscle})
class ExerciseMuscles extends Table {
  TextColumn get exerciseId => text().references(Exercises, #id, onDelete: KeyAction.cascade)();

  /// pecho · hombros · biceps · triceps · abdomen · dorsales · trapecio · lumbar ·
  /// gluteos · cuadriceps · isquios · aductores · pantorrillas
  TextColumn get muscle => text()();

  /// primary · secondary
  TextColumn get role => text()();
  IntColumn get pct => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {exerciseId, muscle};
}
