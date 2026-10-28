/// Borrador de rutina que edita el constructor (F03-08).
///
/// Aprenderás: el estado de una pantalla compleja se modela como un objeto
/// INMUTABLE con métodos que devuelven una copia nueva. Así es fácil de testear
/// (sin widgets) y Riverpod sabe cuándo redibujar.
class DraftItem {
  const DraftItem({
    required this.key,
    required this.exerciseId,
    required this.exerciseName,
    this.sets = 3,
    this.reps = 10,
    this.restSec = 90,
    this.weightKg,
    this.repMin,
    this.repMax,
    this.supersetNext = false,
    this.notes,
    this.lastKg,
  });

  /// Clave estable para ReorderableListView (el mismo ejercicio puede ir 2 veces).
  final String key;
  final String exerciseId;
  final String exerciseName;
  final int sets;
  final int reps;
  final int restSec;

  /// Ajustes avanzados (F03-12), todos opcionales.
  final double? weightKg;
  final int? repMin;
  final int? repMax;

  /// Superserie con el siguiente ejercicio.
  final bool supersetNext;
  final String? notes;

  /// "Última vez: 82,5 kg" (solo lectura, del historial).
  final double? lastKg;

  static const _keep = Object();

  DraftItem copyWith({
    int? sets,
    int? reps,
    int? restSec,
    Object? weightKg = _keep,
    Object? repMin = _keep,
    Object? repMax = _keep,
    bool? supersetNext,
    Object? notes = _keep,
    Object? lastKg = _keep,
  }) => DraftItem(
    key: key,
    exerciseId: exerciseId,
    exerciseName: exerciseName,
    sets: sets ?? this.sets,
    reps: reps ?? this.reps,
    restSec: restSec ?? this.restSec,
    weightKg: identical(weightKg, _keep) ? this.weightKg : weightKg as double?,
    repMin: identical(repMin, _keep) ? this.repMin : repMin as int?,
    repMax: identical(repMax, _keep) ? this.repMax : repMax as int?,
    supersetNext: supersetNext ?? this.supersetNext,
    notes: identical(notes, _keep) ? this.notes : notes as String?,
    lastKg: identical(lastKg, _keep) ? this.lastKg : lastKg as double?,
  );
}

/// Grupos de superserie a partir de "con siguiente": A→B→C comparten número.
List<int?> supersetGroups(List<DraftItem> items) {
  final out = List<int?>.filled(items.length, null);
  var g = 0;
  for (var i = 0; i < items.length; i++) {
    final linkedPrev = i > 0 && items[i - 1].supersetNext;
    if (items[i].supersetNext && i < items.length - 1 || linkedPrev) {
      if (!linkedPrev) g++;
      out[i] = g;
    }
  }
  return out;
}

class RoutineDraft {
  const RoutineDraft({this.id, this.name = '', this.items = const [], this.loading = false});

  /// null = rutina nueva.
  final String? id;
  final String name;
  final List<DraftItem> items;
  final bool loading;

  bool get canSave => name.trim().isNotEmpty && items.isNotEmpty;
  int get totalSets => items.fold(0, (a, i) => a + i.sets);

  /// Duración estimada: ~40 s por serie + el descanso entre series.
  int get estimatedMinutes =>
      (items.fold<int>(0, (a, i) => a + i.sets * (40 + i.restSec)) / 60).round();

  RoutineDraft copyWith({String? name, List<DraftItem>? items, bool? loading}) => RoutineDraft(
    id: id,
    name: name ?? this.name,
    items: items ?? this.items,
    loading: loading ?? this.loading,
  );

  RoutineDraft add(Iterable<DraftItem> more) => copyWith(items: [...items, ...more]);

  RoutineDraft removeAt(int i) => copyWith(items: [...items]..removeAt(i));

  RoutineDraft update(int i, DraftItem Function(DraftItem) f) =>
      copyWith(items: [...items]..[i] = f(items[i]));

  /// Reordenar como ReorderableListView: `newIndex` cuenta con el hueco del elemento.
  RoutineDraft move(int oldIndex, int newIndex) {
    final list = [...items];
    final target = newIndex > oldIndex ? newIndex - 1 : newIndex;
    list.insert(target, list.removeAt(oldIndex));
    return copyWith(items: list);
  }
}
