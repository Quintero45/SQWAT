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
  });

  /// Clave estable para ReorderableListView (el mismo ejercicio puede ir 2 veces).
  final String key;
  final String exerciseId;
  final String exerciseName;
  final int sets;
  final int reps;
  final int restSec;

  DraftItem copyWith({int? sets, int? reps, int? restSec}) => DraftItem(
    key: key,
    exerciseId: exerciseId,
    exerciseName: exerciseName,
    sets: sets ?? this.sets,
    reps: reps ?? this.reps,
    restSec: restSec ?? this.restSec,
  );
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
