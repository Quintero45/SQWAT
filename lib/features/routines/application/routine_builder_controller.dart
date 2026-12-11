import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../../core/l10n/locale_resolver.dart';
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
    final last = await ref
        .read(routineRepositoryProvider)
        .lastKgByExercise(exercises.map((e) => e.id));
    state = state.copyWith(loading: false).add([
      for (final e in exercises)
        DraftItem(
          key: _uuid.v4(),
          exerciseId: e.id,
          exerciseName: localizedName(e.nameEs, e.nameEn),
          sets: settings.defaultSets,
          reps: settings.defaultReps,
          restSec: settings.defaultRestSec,
          lastKg: last[e.id],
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

  // ── Ajustes avanzados (F03-12) ──
  void setWeight(int i, double? kg) =>
      state = state.update(i, (it) => it.copyWith(weightKg: kg == null || kg <= 0 ? null : kg));

  /// Rango de reps: las reps objetivo pasan al máximo del rango.
  void setRange(int i, int min, int max) => state = state.update(
    i,
    (it) => it.repMin == min && it.repMax == max
        ? it.copyWith(repMin: null, repMax: null)
        : it.copyWith(repMin: min, repMax: max, reps: max),
  );
  void setRest(int i, int sec) => state = state.update(i, (it) => it.copyWith(restSec: sec));
  void setSuperset(int i, {required bool next}) =>
      state = state.update(i, (it) => it.copyWith(supersetNext: next));
  void setNotes(int i, String notes) => state = state.update(i, (it) => it.copyWith(notes: notes));

  Future<String> save() => ref.read(routineRepositoryProvider).saveDraft(state);
}

final routineBuilderProvider = NotifierProvider.autoDispose
    .family<RoutineBuilderController, RoutineDraft, String?>(RoutineBuilderController.new);
