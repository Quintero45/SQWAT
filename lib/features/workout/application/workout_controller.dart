import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/feedback/sq_feedback.dart';
import '../../../core/notifications/notifications.dart';
import '../../notifications/data/notif_repository.dart';
import '../../notifications/domain/notif_plan.dart';
import '../../tools/application/pending_warmup.dart';
import '../data/workout_repository.dart';
import '../domain/pr_detector.dart';
import '../domain/progression.dart';
import '../domain/set_type.dart';
import 'progression_settings.dart';
import 'rest_timer.dart';

/// Una fila del logger (F17-01): lo planeado y, si ya se hizo, su id en la BD.
class SetSlot {
  const SetSlot({
    required this.kg,
    required this.reps,
    this.type = SetType.normal,
    this.loggedId,
    this.rir,
    this.isPr = false,
    this.suggested = false,
    this.previous,
  });

  final double kg;
  final int reps;
  final SetType type;
  final String? loggedId;
  final int? rir;
  final bool isPr;

  /// Los valores vienen de la sugerencia (se pintan en Volt hasta que los toques).
  final bool suggested;

  /// "80 kg × 8" de la sesión anterior (misma posición), si existe.
  final PrevSet? previous;

  bool get done => loggedId != null;

  SetSlot copyWith({
    double? kg,
    int? reps,
    SetType? type,
    String? Function()? loggedId,
    int? Function()? rir,
    bool? isPr,
    bool? suggested,
  }) => SetSlot(
    kg: kg ?? this.kg,
    reps: reps ?? this.reps,
    type: type ?? this.type,
    loggedId: loggedId != null ? loggedId() : this.loggedId,
    rir: rir != null ? rir() : this.rir,
    isPr: isPr ?? this.isPr,
    suggested: suggested ?? this.suggested,
    previous: previous,
  );
}

/// Sugerencia de progresión pendiente de aceptar o ignorar (F17-11).
class ProgressOffer {
  const ProgressOffer({
    required this.fromKg,
    required this.toKg,
    required this.reason,
    required this.lastSets,
    required this.lastReps,
  });
  final double fromKg;
  final double toKg;
  final SuggestReason reason;
  final int lastSets;
  final int lastReps;

  double get delta => toKg - fromKg;
}

class ExerciseLog {
  const ExerciseLog({
    required this.plan,
    required this.slots,
    required this.suggestion,
    this.note = '',
    this.offer,
  });

  final ProgressOffer? offer;

  final PlannedExercise plan;
  final List<SetSlot> slots;
  final Suggestion suggestion;
  final String note;

  bool get complete => slots.isNotEmpty && slots.every((s) => s.done);
  int get doneCount => slots.where((s) => s.done).length;

  /// Índice de la primera serie sin hacer (o -1).
  int get activeSlot => slots.indexWhere((s) => !s.done);

  ExerciseLog copyWith({List<SetSlot>? slots, String? note, ProgressOffer? Function()? offer}) =>
      ExerciseLog(
        plan: plan,
        slots: slots ?? this.slots,
        suggestion: suggestion,
        note: note ?? this.note,
        offer: offer != null ? offer() : this.offer,
      );
}

/// Aviso de récord que pinta el logger (F17-06).
class PrNotice {
  const PrNotice({
    required this.exercise,
    required this.kg,
    required this.reps,
    required this.hits,
  });
  final String exercise;
  final double kg;
  final int reps;
  final List<PrHit> hits;

  PrHit get headline => hits.firstWhere((h) => h.kind == PrKind.e1rm, orElse: () => hits.first);
}

class WorkoutState {
  const WorkoutState({
    required this.sessionId,
    required this.title,
    required this.startedAt,
    required this.exercises,
    this.current = 0,
    this.rirFor,
    this.pr,
    this.loading = false,
  });

  final String sessionId;
  final String title;
  final DateTime startedAt;
  final List<ExerciseLog> exercises;
  final int current;

  /// Serie recién hecha que muestra la tarjeta RIR: (ejercicio, serie).
  final (int, int)? rirFor;
  final PrNotice? pr;
  final bool loading;

  ExerciseLog? get exercise => exercises.isEmpty ? null : exercises[current];
  int get totalSets => exercises.fold(0, (a, e) => a + e.slots.length);
  int get doneSets => exercises.fold(0, (a, e) => a + e.doneCount);
  double get progress => totalSets == 0 ? 0 : doneSets / totalSets;
  bool get allDone => exercises.isNotEmpty && exercises.every((e) => e.complete);

  WorkoutState copyWith({
    List<ExerciseLog>? exercises,
    int? current,
    (int, int)? Function()? rirFor,
    PrNotice? Function()? pr,
    bool? loading,
  }) => WorkoutState(
    sessionId: sessionId,
    title: title,
    startedAt: startedAt,
    exercises: exercises ?? this.exercises,
    current: current ?? this.current,
    rirFor: rirFor != null ? rirFor() : this.rirFor,
    pr: pr != null ? pr() : this.pr,
    loading: loading ?? this.loading,
  );
}

/// Cerebro del logger (tareas 1.16–1.19). Una instancia por sesión.
///
/// Aprenderás:
/// - El estado es INMUTABLE: cada toque crea uno nuevo (`copyWith`), y Riverpod
///   repinta solo lo que cambió.
/// - "✓ en un toque": la fila ya trae kg/reps sugeridos; confirmar = guardar.
/// - Superserie: tras una serie de A pasas a B sin descanso; el descanso llega al
///   cerrar la ronda.
class WorkoutController extends Notifier<WorkoutState?> {
  WorkoutController(this.sessionId);

  final String sessionId;

  WorkoutRepository get _repo => ref.read(workoutRepositoryProvider);

  @override
  WorkoutState? build() {
    ref.listen(pendingWarmupProvider, (_, w) {
      if (w != null) _applyWarmup();
    });
    unawaited(_load());
    return null;
  }

  /// Inserta las series de calentamiento pendientes (F12-04) antes de la primera
  /// serie sin hacer del ejercicio. Devuelve cuántas se añadieron.
  int _applyWarmup() {
    final w = ref.read(pendingWarmupProvider);
    final s = state;
    if (w == null || s == null || w.sessionId != sessionId) return 0;
    final ex = s.exercises.indexWhere((e) => e.plan.exerciseId == w.exerciseId);
    if (ex < 0) return 0;
    final e = s.exercises[ex];
    var at = e.slots.indexWhere((x) => !x.done);
    if (at < 0) at = e.slots.length;
    _setExercise(
      ex,
      e.copyWith(
        slots: [...e.slots]
          ..insertAll(at, [
            for (final x in w.sets) SetSlot(kg: x.kg, reps: x.reps, type: SetType.warmup),
          ]),
      ),
    );
    state = state!.copyWith(current: ex);
    ref.read(pendingWarmupProvider.notifier).clear();
    return w.sets.length;
  }

  String get _decidedKey => 'progression.decided.$sessionId';
  Map<String, String> _decided = {};
  ProgressionSettings _prefs = const ProgressionSettings();

  Future<void> _load() async {
    final db = ref.read(databaseProvider);
    final raw = await db.profileDao.getMeta(_decidedKey);
    _decided = raw == null ? {} : (jsonDecode(raw) as Map<String, dynamic>).cast<String, String>();
    _prefs = await ProgressionSettingsNotifier.load(ref);
    final s = await _repo.session(sessionId);
    final plan = await _repo.plan(sessionId);
    final title = await _repo.routineName(s.routineId) ?? 'Entreno libre';
    final logged = await _repo.watchSets(sessionId).first;
    final exercises = <ExerciseLog>[];
    final shown = <String>{};
    for (final p in plan) {
      // Cambio de ejercicio (F17-08): las series ya hechas del original se quedan
      // justo antes, como un ejercicio terminado.
      final from = p.swappedFrom;
      if (from != null && !shown.contains(from) && logged.any((l) => l.exerciseId == from)) {
        shown.add(from);
        final old = PlannedExercise(
          exerciseId: from,
          name: await _repo.exerciseName(from),
          sets: 0,
          reps: p.reps,
          restSec: p.restSec,
        );
        exercises.add(await _buildLog(old, logged.where((l) => l.exerciseId == from).toList()));
      }
      shown.add(p.exerciseId);
      exercises.add(await _buildLog(p, logged.where((l) => l.exerciseId == p.exerciseId).toList()));
    }
    // Ejercicios registrados que no estaban en la rutina (sesión reanudada).
    for (final id in logged.map((l) => l.exerciseId).toSet()) {
      if (shown.contains(id)) continue;
      final p = PlannedExercise(
        exerciseId: id,
        name: await _repo.exerciseName(id),
        sets: 0,
        reps: 10,
        restSec: 90,
      );
      exercises.add(await _buildLog(p, logged.where((l) => l.exerciseId == id).toList()));
    }
    var current = exercises.indexWhere((e) => !e.complete);
    if (current < 0) current = 0;
    state = WorkoutState(
      sessionId: sessionId,
      title: title,
      startedAt: s.startedAt,
      exercises: exercises,
      current: current,
    );
    _applyWarmup();
  }

  Future<ExerciseLog> _buildLog(PlannedExercise p, List<SetLog> logged) async {
    final prev = await _repo.previousSets(p.exerciseId, excludeSession: sessionId);
    Suggestion sug;
    ProgressOffer? offer;
    if (p.fromPlan && p.kg != null) {
      sug = Suggestion(kg: p.kg!, reps: p.reps, reason: SuggestReason.repeat);
    } else if (!_prefs.enabled) {
      final s0 = Progression.suggest(previous: prev, targetReps: p.reps, plannedKg: p.kg);
      final work = prev.where((x) => x.type.countsForStats);
      sug = s0.reason == SuggestReason.addWeight
          ? Suggestion(
              kg: work.map((x) => x.kg).reduce((a, b) => a > b ? a : b),
              reps: p.reps,
              reason: SuggestReason.repeat,
            )
          : s0;
    } else {
      final recent = await _repo.recentSets(p.exerciseId, excludeSession: sessionId);
      final group = await _repo.liftGroup(p.exerciseId);
      sug = AutoProgression.suggest(
        recent: recent,
        targetReps: p.reps,
        step: _prefs.step(group),
        plannedKg: p.kg,
        rule: _prefs.rule,
        deload: _prefs.deload,
      );
      if (sug.reason == SuggestReason.addWeight || sug.reason == SuggestReason.deload) {
        final work = recent.first.where((x) => x.type.countsForStats).toList();
        final base = work.map((x) => x.kg).reduce((a, b) => a > b ? a : b);
        final d = _decided[p.exerciseId];
        if (d == 'i') {
          sug = Suggestion(kg: base, reps: p.reps, reason: SuggestReason.repeat);
        } else if (d == null && logged.isEmpty) {
          offer = ProgressOffer(
            fromKg: base,
            toKg: sug.kg,
            reason: sug.reason,
            lastSets: work.length,
            lastReps: work.map((x) => x.reps).reduce((a, b) => a < b ? a : b),
          );
        }
      }
    }
    final count = p.sets > logged.length ? p.sets : logged.length;
    final work = prev.where((s) => s.type.countsForStats).toList();
    final slots = <SetSlot>[];
    for (var i = 0; i < count; i++) {
      final PrevSet? pv = i < prev.length ? prev[i] : (work.isEmpty ? null : work.last);
      if (i < logged.length) {
        final l = logged[i];
        slots.add(
          SetSlot(
            kg: l.kg,
            reps: l.reps,
            type: SetType.fromCode(l.setType),
            loggedId: l.id,
            rir: l.rir,
            isPr: l.isPr,
            previous: pv,
          ),
        );
      } else {
        slots.add(
          SetSlot(
            kg: sug.kg,
            reps: sug.reps,
            suggested: sug.isIncrease || sug.reason == SuggestReason.deload,
            previous: pv,
          ),
        );
      }
    }
    return ExerciseLog(plan: p, slots: slots, suggestion: sug, offer: offer);
  }

  Future<void> _decide(String exerciseId, String v) async {
    _decided = {..._decided, exerciseId: v};
    await ref.read(databaseProvider).profileDao.setMeta(_decidedKey, jsonEncode(_decided));
  }

  /// F17-11 · Aceptar: todas las series pendientes quedan con el peso nuevo y la
  /// rutina lo recuerda.
  Future<void> acceptOffer(int ex) async {
    final e = state!.exercises[ex];
    final o = e.offer;
    if (o == null) return;
    _setExercise(
      ex,
      e.copyWith(
        offer: () => null,
        slots: [for (final x in e.slots) x.done ? x : x.copyWith(kg: o.toKg, suggested: true)],
      ),
    );
    await _decide(e.plan.exerciseId, 'a');
    final pos = e.plan.position;
    if (pos != null && e.plan.swappedFrom == null) {
      await _repo.acceptProgression(sessionId: sessionId, position: pos, kg: o.toKg);
    }
  }

  /// F17-11 · Ignorar: se mantiene el peso de la última vez.
  Future<void> ignoreOffer(int ex) async {
    final e = state!.exercises[ex];
    final o = e.offer;
    if (o == null) return;
    _setExercise(
      ex,
      e.copyWith(
        offer: () => null,
        slots: [for (final x in e.slots) x.done ? x : x.copyWith(kg: o.fromKg, suggested: false)],
      ),
    );
    await _decide(e.plan.exerciseId, 'i');
  }

  void _setExercise(int i, ExerciseLog e) {
    final s = state!;
    state = s.copyWith(exercises: [...s.exercises]..[i] = e);
  }

  void _setSlot(int ex, int i, SetSlot slot) {
    final e = state!.exercises[ex];
    _setExercise(ex, e.copyWith(slots: [...e.slots]..[i] = slot));
  }

  void select(int i) {
    final s = state;
    if (s == null || i < 0 || i >= s.exercises.length) return;
    state = s.copyWith(current: i, rirFor: () => null);
  }

  void setKg(int ex, int i, double kg) {
    final slot = state!.exercises[ex].slots[i];
    _setSlot(ex, i, slot.copyWith(kg: kg < 0 ? 0 : Progression.roundKg(kg), suggested: false));
  }

  void setReps(int ex, int i, int reps) {
    final slot = state!.exercises[ex].slots[i];
    _setSlot(ex, i, slot.copyWith(reps: reps < 0 ? 0 : reps, suggested: false));
  }

  /// Cambia el tipo (tocar el número de serie → hoja F17-02). Si ya está guardada, se re-registra.
  Future<void> setType(int ex, int i, SetType type) async {
    final slot = state!.exercises[ex].slots[i];
    _setSlot(ex, i, slot.copyWith(type: type));
    if (slot.done) {
      await _repo.deleteSet(slot.loggedId!);
      final e = state!.exercises[ex];
      final r = await _repo.logSet(
        sessionId: sessionId,
        exerciseId: e.plan.exerciseId,
        setIndex: i,
        kg: slot.kg,
        reps: slot.reps,
        type: type,
        rir: slot.rir,
        supersetGroup: e.plan.supersetGroup,
      );
      _setSlot(
        ex,
        i,
        state!.exercises[ex].slots[i].copyWith(loggedId: () => r.id, isPr: r.hits.isNotEmpty),
      );
    }
  }

  /// ✓ — guarda la serie al momento. Devuelve los récords batidos.
  Future<List<PrHit>> complete(int ex, int i) async {
    final s = state!;
    final e = s.exercises[ex];
    final slot = e.slots[i];
    if (slot.done) return const [];
    final r = await _repo.logSet(
      sessionId: sessionId,
      exerciseId: e.plan.exerciseId,
      setIndex: i,
      kg: slot.kg,
      reps: slot.reps,
      type: slot.type,
      supersetGroup: e.plan.supersetGroup,
      swappedFrom: e.plan.swappedFrom,
    );
    _setSlot(ex, i, slot.copyWith(loggedId: () => r.id, isPr: r.hits.isNotEmpty, suggested: false));
    if (r.hits.isNotEmpty) {
      unawaited(SqFeedback.pr());
      // Fase 5: el aviso sale EN EL MOMENTO del récord (si el tipo "PR" está activo).
      unawaited(
        _notifyPr(
          '${e.plan.name.toUpperCase()} ${nextSetLabel(slot.kg, slot.reps).replaceAll(' kg', '')}',
        ),
      );
      state = state!.copyWith(
        pr: () => PrNotice(exercise: e.plan.name, kg: slot.kg, reps: slot.reps, hits: r.hits),
      );
    } else {
      unawaited(SqFeedback.setDone());
    }
    state = state!.copyWith(rirFor: () => (ex, i));
    _afterSet(ex);
    return r.hits;
  }

  /// Completa la serie activa del ejercicio actual (botón grande del pie).
  Future<List<PrHit>> completeActive() async {
    final s = state;
    if (s == null || s.exercise == null) return const [];
    final i = s.exercise!.activeSlot;
    if (i < 0) return const [];
    return complete(s.current, i);
  }

  /// Superserie y descanso tras una serie.
  void _afterSet(int ex) {
    final s = state!;
    final e = s.exercises[ex];
    final g = e.plan.supersetGroup;
    var nextEx = e.complete ? s.exercises.indexWhere((x) => !x.complete) : ex;
    if (g != null) {
      final members = [
        for (var k = 0; k < s.exercises.length; k++)
          if (s.exercises[k].plan.supersetGroup == g) k,
      ];
      final pos = members.indexOf(ex);
      // Siguiente miembro que aún no hizo esta ronda → pasa a él SIN descanso.
      for (var step = 1; step < members.length; step++) {
        final k = members[(pos + step) % members.length];
        final o = s.exercises[k];
        if (!o.complete && o.doneCount < e.doneCount) {
          state = s.copyWith(current: k);
          ref.read(restTimerProvider.notifier).skip();
          return;
        }
      }
      // Ronda cerrada: descanso y vuelta al primer miembro con series pendientes.
      final first = members.where((k) => !s.exercises[k].complete).firstOrNull;
      if (first != null) nextEx = first;
    }
    if (nextEx < 0) {
      ref.read(restTimerProvider.notifier).skip();
      return;
    }
    final target = s.exercises[nextEx];
    final slot = target.slots[target.activeSlot];
    if (nextEx != ex) state = s.copyWith(current: nextEx);
    ref
        .read(restTimerProvider.notifier)
        .start(
          e.plan.restSec,
          title: '${target.plan.name} · serie ${target.activeSlot + 1} de ${target.slots.length}',
          next: nextSetLabel(slot.kg, slot.reps),
          session:
              '${s.title} · ${DateTime.now().difference(s.startedAt).inMinutes} min · '
              '${s.doneSets} series',
        );
  }

  Future<void> setRir(int? rir) async {
    final s = state;
    final at = s?.rirFor;
    if (s == null || at == null) return;
    final slot = s.exercises[at.$1].slots[at.$2];
    state = s.copyWith(rirFor: () => null);
    if (rir == null || !slot.done) return;
    await _repo.setRir(slot.loggedId!, rir);
    _setSlot(at.$1, at.$2, slot.copyWith(rir: () => rir));
  }

  /// Cambia el ejercicio [ex] por [toExerciseId] (máquina ocupada, F17-08).
  /// Conserva las series hechas; las pendientes pasan al nuevo ejercicio.
  Future<void> swap(int ex, String toExerciseId, {required bool always}) async {
    final e = state!.exercises[ex];
    final pos = e.plan.position;
    if (pos == null || e.plan.exerciseId == toExerciseId) return;
    final remaining = e.slots.where((x) => !x.done).length;
    await _repo.swapExercise(
      sessionId: sessionId,
      position: pos,
      toExerciseId: toExerciseId,
      remainingSets: remaining < 1 ? 1 : remaining,
      always: always,
    );
    await _load();
    final i = state!.exercises.indexWhere(
      (x) => x.plan.position == pos && x.plan.exerciseId == toExerciseId,
    );
    if (i >= 0) state = state!.copyWith(current: i);
  }

  void dismissPr() => state = state?.copyWith(pr: () => null);

  void addSet(int ex) {
    final e = state!.exercises[ex];
    final last = e.slots.isEmpty ? null : e.slots.last;
    _setExercise(
      ex,
      e.copyWith(
        slots: [
          ...e.slots,
          SetSlot(kg: last?.kg ?? e.suggestion.kg, reps: last?.reps ?? e.suggestion.reps),
        ],
      ),
    );
  }

  /// Borra una serie (deslizar). Devuelve una función para DESHACER.
  Future<Future<void> Function()> removeSet(int ex, int i) async {
    final e = state!.exercises[ex];
    final slot = e.slots[i];
    SetLog? row;
    if (slot.done) row = await _repo.deleteSet(slot.loggedId!);
    final now = state!.exercises[ex];
    _setExercise(ex, now.copyWith(slots: [...now.slots]..removeAt(i)));
    unawaited(SqFeedback.warn());
    return () async {
      if (row != null) await _repo.restoreSet(row);
      final cur = state!.exercises[ex];
      final at = i > cur.slots.length ? cur.slots.length : i;
      _setExercise(ex, cur.copyWith(slots: [...cur.slots]..insert(at, slot)));
    };
  }

  void setNote(int ex, String note) => _setExercise(ex, state!.exercises[ex].copyWith(note: note));

  /// Aviso de PR con COMPARTIR (F16-03), solo si el usuario no lo ha apagado.
  Future<void> _notifyPr(String headline) async {
    try {
      final prefs = await ref.read(notifPrefsRepositoryProvider).load();
      if (!prefs.has(NotifType.pr)) return;
      await ref.read(notificationsProvider).showPr(headline: headline, sessionId: sessionId);
    } catch (e) {
      debugPrint('pr notif: $e');
    }
  }

  Future<SessionSummary> finish() async {
    ref.read(restTimerProvider.notifier).skip();
    final s = state!;
    final notes = [
      for (final e in s.exercises)
        if (e.note.trim().isNotEmpty) '${e.plan.name}: ${e.note.trim()}',
    ].join('\n');
    if (notes.isNotEmpty) await _repo.saveNotes(sessionId, notes);
    if (s.doneSets == 0) {
      final summary = await _repo.summary(sessionId);
      await _repo.discard(sessionId);
      return summary;
    }
    return _repo.finish(sessionId);
  }
}

final workoutControllerProvider = NotifierProvider.autoDispose
    .family<WorkoutController, WorkoutState?, String>(WorkoutController.new);
