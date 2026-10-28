import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../onboarding/data/profile_repository.dart';
import '../data/routine_repository.dart';
import '../domain/routine_draft.dart';

/// Estado del constructor de rutina (F03-08…11). Uno por rutina (family):
/// `routineBuilderProvider(null)` = nueva, `routineBuilderProvider(id)` = editar.
///
/// Aprenderás: el Notifier carga lo guardado (async) y luego cada toque crea
/// un borrador nuevo e inmutable. Nada se escribe en la BD hasta GUARDAR.
class RoutineBuilderController extends Notifier<RoutineDraft> {
  RoutineBuilderController(this.routineId);

  final String? routineId;
  static const _uuid = Uuid();

  @override
  RoutineDraft build() {
    if (routineId == null) return const RoutineDraft();
    Future(() async {
      final d = await ref.read(routineRepositoryProvider).loadDraft(routineId!);
      // Si el usuario ya tocó algo mientras cargaba, no lo pisamos.
      if (state.loading) state = d;
    });
    return RoutineDraft(id: routineId, loading: true);
  }

  void rename(String name) => state = state.copyWith(name: name);

  /// Añade ejercicios con las series/reps/descanso por defecto del usuario.
  Future<void> addExercises(List<Exercise> exercises) async {
    final settings = await ref.read(profileRepositoryProvider).watchSettings().first;
    state = state.copyWith(loading: false).add([
      for (final e in exercises)
        DraftItem(
          key: _uuid.v4(),
          exerciseId: e.id,
          exerciseName: e.nameEs,
          sets: settings.defaultSets,
          reps: settings.defaultReps,
          restSec: settings.defaultRestSec,
        ),
    ]);
  }

  void remove(int i) => state = state.removeAt(i);
  void move(int from, int to) => state = state.move(from, to);
  void setSets(int i, int v) => state = state.update(i, (it) => it.copyWith(sets: v));
  void setReps(int i, int v) => state = state.update(i, (it) => it.copyWith(reps: v));

  /// Descanso en ciclo 60 → 90 → 120 → 180 → 60 (un toque, sin diálogos).
  void cycleRest(int i) => state = state.update(i, (it) {
    const steps = [60, 90, 120, 180];
    final idx = steps.indexOf(it.restSec);
    return it.copyWith(restSec: steps[(idx + 1) % steps.length]);
  });

  Future<String> save() => ref.read(routineRepositoryProvider).saveDraft(state);
}

final routineBuilderProvider = NotifierProvider.autoDispose
    .family<RoutineBuilderController, RoutineDraft, String?>(RoutineBuilderController.new);
