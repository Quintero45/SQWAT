import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/l10n/locale_resolver.dart';
import '../../../core/utils/normalize.dart';

/// Un error típico de técnica, ya decodificado del JSON de la ficha.
typedef ExerciseMistake = ({String title, String callout, String why, List<String> highlight});

/// Un fotograma de la demo (F05-06): SVG 200×200 + texto bajo la demo.
typedef DemoFrame = ({int index, String caption, String asset});

/// Ficha ampliada (Fase 7D). null o lista vacía = sección oculta.
typedef ExerciseExtras = ({
  String? suits,
  String? adjust,
  List<({String zone, String text})> cautions,
  List<String> variants,
});

/// Todo lo que muestra la ficha de un ejercicio (tarea 1.11).
class ExerciseDetail {
  const ExerciseDetail({required this.exercise, required this.muscles, this.content});

  final Exercise exercise;
  final List<ExerciseMuscle> muscles;

  /// null = ejercicio sin ficha completa → se muestra la plantilla genérica (F05-18).
  final ExerciseContent? content;

  /// Versión inglesa de la ficha (seed v7). null si el idioma no es inglés o la ficha no la trae.
  /// Cada campo cae al español si falta.
  Map<String, dynamic>? get _en {
    final raw = content?.contentEnJson;
    if (raw == null || !isEnglishLocale) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  List<String>? _enList(String key) {
    final v = _en?[key];
    return v == null ? null : (v as List<dynamic>).cast<String>();
  }

  String get description => (_en?['description'] as String?) ?? content?.descriptionEs ?? '';

  String get purpose => (_en?['purpose'] as String?) ?? content?.purposeEs ?? '';

  List<String> get steps => _enList('steps') ?? content?.stepsJson ?? const [];

  List<String> get benefits => _enList('benefits') ?? content?.benefitsJson ?? const [];

  String? get breathing => (_en?['breathing'] as String?) ?? content?.breathingEs;

  List<ExerciseMistake> get mistakes {
    final raw = content?.mistakesJson;
    if (raw == null) return const [];
    final es = (jsonDecode(raw) as List<dynamic>).cast<Map<String, dynamic>>();
    final en = (_en?['mistakes'] as List<dynamic>?)?.cast<Map<String, dynamic>>();
    final result = <ExerciseMistake>[];
    for (var i = 0; i < es.length; i++) {
      final m = en != null && i < en.length ? en[i] : es[i];
      result.add((
        title: m['title'] as String,
        callout: m['callout'] as String,
        why: m['why'] as String? ?? '',
        highlight: (m['highlight'] as List<dynamic>).cast<String>(),
      ));
    }
    return result;
  }

  List<DemoFrame> get frames {
    final raw = content?.demoFramesJson;
    if (raw == null) return const [];
    final captions = _enList('frames');
    return [
      for (final (i, f) in (jsonDecode(raw) as List<dynamic>).cast<Map<String, dynamic>>().indexed)
        (
          index: f['index'] as int,
          caption: captions != null && i < captions.length ? captions[i] : f['caption'] as String,
          asset: f['asset'] as String,
        ),
    ];
  }

  ExerciseExtras get extras {
    final raw = content?.extrasJson;
    final en = _en;
    if (raw == null) return (suits: null, adjust: null, cautions: const [], variants: const []);
    final es = jsonDecode(raw) as Map<String, dynamic>;
    // Cada clave: la inglesa si existe, si no la española.
    Object? pick(String k) => en?[k] ?? es[k];
    List<String> list(String k) => ((pick(k) as List<dynamic>?) ?? const []).cast<String>();
    final c = (pick('cautions') as Map<String, dynamic>?) ?? const {};
    return (
      suits: pick('suits') as String?,
      adjust: pick('adjust') as String?,
      cautions: [for (final e in c.entries) (zone: e.key, text: e.value as String)],
      variants: list('variants'),
    );
  }

  /// `tiempo` (plancha, paseo del granjero): las "reps" son segundos.
  bool get isTimed => exercise.logType == 'tiempo';

  List<ExerciseMuscle> get primary => muscles.where((m) => m.role == 'primary').toList();
  List<ExerciseMuscle> get secondary => muscles.where((m) => m.role == 'secondary').toList();
}

/// Filtros de la biblioteca (F05-01/02). Inmutable: cada cambio crea uno nuevo.
class LibraryFilter {
  const LibraryFilter({this.query = '', this.muscle, this.equipment, this.type});

  final String query;
  final String? muscle;
  final String? equipment;
  final String? type;

  bool get isEmpty => query.trim().isEmpty && muscle == null && equipment == null && type == null;
  int get activeCount => [muscle, equipment, type].whereType<String>().length;

  LibraryFilter copyWith({
    String? query,
    String? Function()? muscle,
    String? Function()? equipment,
    String? Function()? type,
  }) => LibraryFilter(
    query: query ?? this.query,
    muscle: muscle == null ? this.muscle : muscle(),
    equipment: equipment == null ? this.equipment : equipment(),
    type: type == null ? this.type : type(),
  );
}

/// Filtra en memoria (40–300 ejercicios: es instantáneo y evita SQL complicado).
///
/// Aprenderás: la búsqueda "sin acentos" compara textos NORMALIZADOS
/// ("press banca" encuentra "Press de banca"; "biceps" encuentra "Bíceps").
/// Cada palabra del texto tiene que aparecer, en cualquier orden.
List<Exercise> applyLibraryFilter(
  List<Exercise> all,
  Map<String, List<ExerciseMuscle>> musclesByExercise,
  LibraryFilter f,
) {
  final words = normalizeForSearch(f.query).split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
  return [
    for (final e in all)
      if (_matches(e, musclesByExercise[e.id] ?? const [], words, f)) e,
  ];
}

bool _matches(Exercise e, List<ExerciseMuscle> muscles, Iterable<String> words, LibraryFilter f) {
  if (f.type != null && e.type != f.type) return false;
  if (f.equipment != null && !e.equipmentJson.contains(f.equipment)) return false;
  if (f.muscle != null && !muscles.any((m) => m.muscle == f.muscle && m.role == 'primary')) {
    return false;
  }
  if (words.isEmpty) return true;
  final haystack = '${e.slug} ${normalizeForSearch(e.nameEs)} ${normalizeForSearch(e.nameEn)}';
  return words.every(haystack.contains);
}

class ExerciseRepository {
  ExerciseRepository(this._db, {Uuid uuid = const Uuid()}) : _uuid = uuid;

  final AppDatabase _db;
  final Uuid _uuid;

  /// En español la BD ordena por nombre en español; en inglés se reordena por nombre en inglés.
  Stream<List<Exercise>> watchAll() => _db.exercisesDao.watchAll().map((list) {
    if (!isEnglishLocale) return list;
    return [...list]..sort(
      (a, b) => localizedName(
        a.nameEs,
        a.nameEn,
      ).toLowerCase().compareTo(localizedName(b.nameEs, b.nameEn).toLowerCase()),
    );
  });

  Future<List<Exercise>> search(String query) =>
      _db.exercisesDao.searchBySlug(normalizeForSearch(query));

  Stream<Map<String, List<ExerciseMuscle>>> watchMusclesByExercise() =>
      _db.exercisesDao.watchAllMuscles().map((rows) {
        final map = <String, List<ExerciseMuscle>>{};
        for (final m in rows) {
          (map[m.exerciseId] ??= []).add(m);
        }
        return map;
      });

  Stream<ExerciseDetail?> watchDetail(String id) async* {
    await for (final e in _db.exercisesDao.watchById(id)) {
      if (e == null) {
        yield null;
        continue;
      }
      yield ExerciseDetail(
        exercise: e,
        muscles: await _db.exercisesDao.musclesFor(id),
        content: await _db.exercisesDao.contentFor(id),
      );
    }
  }

  Future<void> toggleFavorite(Exercise e) =>
      _db.exercisesDao.toggleFavorite(e.id, value: !e.isFavorite);

  /// Ejercicio personalizado: solo el nombre es obligatorio (F05-04 / F03-10).
  Future<String> createCustom(String name, {String type = 'aislado'}) async {
    final clean = name.trim();
    var slug = normalizeForSearch(clean);
    // El slug es único: si ya existe, se añade un sufijo ("curl 2").
    for (var n = 2; await _db.exercisesDao.slugExists(slug); n++) {
      slug = '${normalizeForSearch(clean)} $n';
    }
    final id = _uuid.v4();
    await _db.exercisesDao.insertCustom(
      ExercisesCompanion.insert(
        id: id,
        nameEs: clean,
        nameEn: clean,
        slug: slug,
        type: type,
        isCustom: const Value(true),
      ),
    );
    return id;
  }
}

final exerciseRepositoryProvider = Provider<ExerciseRepository>(
  (ref) => ExerciseRepository(ref.watch(databaseProvider)),
);

/// Stream reactivo: cualquier widget que lo "watch" se redibuja al cambiar la BD.
final exercisesProvider = StreamProvider<List<Exercise>>(
  (ref) => ref.watch(exerciseRepositoryProvider).watchAll(),
);

final exerciseMusclesProvider = StreamProvider<Map<String, List<ExerciseMuscle>>>(
  (ref) => ref.watch(exerciseRepositoryProvider).watchMusclesByExercise(),
);

final exerciseDetailProvider = StreamProvider.autoDispose.family<ExerciseDetail?, String>(
  (ref, id) => ref.watch(exerciseRepositoryProvider).watchDetail(id),
);
