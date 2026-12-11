import 'dart:convert';

import 'package:drift/drift.dart';

import '../app_database.dart';

/// Carga la biblioteca (375 ejercicios, seedVersion 7) y plantillas desde `assets/seed/seed_v1.json`.
///
/// Aprenderás:
/// - **Idempotente**: puedes llamarlo 100 veces y el resultado es el mismo
///   (usa upsert y compara `seedVersion` con lo guardado en `app_meta`).
/// - **Versionado de datos**: si en una actualización subes `seedVersion`,
///   se vuelve a aplicar SIN pisar favoritos ni ejercicios personalizados.
/// - El JSON se recibe como función para poder pasar uno falso en tests.
class SeedLoader {
  SeedLoader(this._db, this._readJson);

  final AppDatabase _db;
  final Future<String> Function() _readJson;

  static const metaKey = 'seed_version';

  /// Devuelve true si aplicó el seed, false si ya estaba al día.
  Future<bool> run() async {
    final raw = jsonDecode(await _readJson()) as Map<String, dynamic>;
    final version = raw['seedVersion'] as int;
    final current = int.tryParse(await _db.profileDao.getMeta(metaKey) ?? '') ?? 0;
    if (current >= version) return false;

    await _db.transaction(() async {
      for (final e in (raw['exercises'] as List<dynamic>).cast<Map<String, dynamic>>()) {
        await _seedExercise(e, version);
      }
      for (final t in (raw['templates'] as List<dynamic>).cast<Map<String, dynamic>>()) {
        await _db.routinesDao.upsertTemplate(
          TemplatesCompanion.insert(
            id: t['id'] as String,
            nameEs: t['nameEs'] as String,
            nameEn: t['nameEn'] as String,
            daysPerWeek: t['daysPerWeek'] as int,
            goal: t['goal'] as String,
            payloadJson: jsonEncode(t['routines']),
          ),
        );
      }
      await _db.profileDao.setMeta(metaKey, '$version');
    });
    return true;
  }

  /// Si otro ejercicio (p. ej. uno personalizado) ya usa el `slug` de este
  /// ejercicio del seed, se le pone un slug libre (`… mio`, `… mio 2`…).
  /// El id, el nombre y el historial del personalizado no cambian: la
  /// actualización nunca falla por `UNIQUE(slug)`.
  Future<void> _freeSlug(String id, String slug) async {
    final clash = await _db
        .customSelect(
          'SELECT id FROM exercises WHERE slug = ? AND id != ?',
          variables: [Variable<String>(slug), Variable<String>(id)],
        )
        .get();
    for (final r in clash) {
      var n = 1;
      String candidate() => n == 1 ? '$slug mio' : '$slug mio $n';
      while ((await _db
              .customSelect(
                'SELECT 1 FROM exercises WHERE slug = ?',
                variables: [Variable<String>(candidate())],
              )
              .get())
          .isNotEmpty) {
        n++;
      }
      await _db.customUpdate(
        'UPDATE exercises SET slug = ? WHERE id = ?',
        variables: [Variable<String>(candidate()), Variable<String>(r.read<String>('id'))],
        updates: {_db.exercises},
      );
    }
  }

  Future<void> _seedExercise(Map<String, dynamic> e, int version) async {
    final id = e['id'] as String;
    await _freeSlug(id, e['slug'] as String);
    List<String> strings(Object? v) => (v as List<dynamic>).cast<String>();
    final muscles = (e['muscles'] as List<dynamic>).cast<Map<String, dynamic>>();
    final content = e['content'] as Map<String, dynamic>?;
    // Fase 7D (seed v5): ficha ampliada, solo si el ejercicio la trae.
    final extras = {
      for (final k in const ['suits', 'adjust', 'cautions', 'variants'])
        if (content?[k] != null) k: content![k],
    };
    await _db.exercisesDao.upsertSeedExercise(
      ExercisesCompanion.insert(
        id: id,
        nameEs: e['nameEs'] as String,
        nameEn: e['nameEn'] as String,
        slug: e['slug'] as String,
        type: e['type'] as String,
        logType: Value(e['logType'] as String),
        equipmentJson: Value(strings(e['equipment'])),
        difficulty: Value(e['difficulty'] as int),
        contentVersion: Value(version),
        pattern: Value(e['pattern'] as String?),
        rank: Value(e['rank'] as int? ?? 3),
        level: Value(e['level'] as String?),
      ),
      [
        for (final m in muscles)
          ExerciseMusclesCompanion.insert(
            exerciseId: id,
            muscle: m['muscle'] as String,
            role: m['role'] as String,
            pct: Value(m['pct'] as int),
          ),
      ],
      content == null
          ? null
          : ExerciseContentsCompanion.insert(
              exerciseId: id,
              descriptionEs: content['description'] as String,
              purposeEs: content['purpose'] as String,
              stepsJson: strings(content['steps']),
              benefitsJson: strings(content['benefits']),
              mistakesJson: jsonEncode(content['mistakes']),
              demoFramesJson: Value(jsonEncode(content['frames'] ?? const [])),
              breathingEs: Value(content['breathing'] as String?),
              extrasJson: Value(extras.isEmpty ? null : jsonEncode(extras)),
              // Fase 9 (seed v7): ficha en inglés, misma forma que la española.
              contentEnJson: Value(e['contentEn'] == null ? null : jsonEncode(e['contentEn'])),
            ),
    );
  }
}
