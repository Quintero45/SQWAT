import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/notifications/notifications.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../application/rest_timer.dart';
import '../application/workout_controller.dart';
import '../data/workout_repository.dart';
import '../domain/pr_detector.dart';
import '../domain/progression.dart';
import '../domain/set_type.dart';
import 'progression_widgets.dart';
import 'swap_sheet.dart';
import 'workout_widgets.dart';

/// Registro del entreno (Figma F04-01 / F17-01).
///
/// Aprenderás: la pantalla solo PINTA [WorkoutState] y llama a métodos del
/// controlador; toda la lógica (guardar, descanso, récords) vive fuera y tiene tests.
class WorkoutPage extends ConsumerStatefulWidget {
  const WorkoutPage({required this.sessionId, super.key});

  final String sessionId;

  @override
  ConsumerState<WorkoutPage> createState() => _WorkoutPageState();
}

class _WorkoutPageState extends ConsumerState<WorkoutPage> {
  Timer? _prTimer;

  @override
  void initState() {
    super.initState();
    // Android 13+: pide el permiso de notificaciones (solo pregunta una vez).
    unawaited(ref.read(notificationsProvider).requestPermission());
  }

  @override
  void dispose() {
    _prTimer?.cancel();
    super.dispose();
  }

  WorkoutController get _ctl => ref.read(workoutControllerProvider(widget.sessionId).notifier);

  Future<void> _complete(int ex, int i) async {
    final hits = await _ctl.complete(ex, i);
    if (hits.isNotEmpty) {
      _prTimer?.cancel();
      _prTimer = Timer(const Duration(seconds: 5), () {
        if (mounted) _ctl.dismissPr();
      });
    }
  }

  Future<void> _primary(WorkoutState s) async {
    final ex = s.exercise!;
    if (s.allDone) return _finish(s);
    if (ex.complete) {
      final next = s.exercises.indexWhere((e) => !e.complete);
      _ctl.select(next);
      return;
    }
    await _complete(s.current, ex.activeSlot);
  }

  Future<void> _finish(WorkoutState s) async {
    final l = AppLocalizations.of(context);
    if (!s.allDone) {
      final ok = await showSqSheet<bool>(
        context,
        title: l.finishQuestion,
        child: _FinishBody(done: s.doneSets, total: s.totalSets),
      );
      if (ok != true) return;
    }
    final sum = await _ctl.finish();
    ref.read(restTimerProvider.notifier).skip();
    if (!mounted) return;
    if (sum.sets == 0) {
      context.go(Routes.today);
    } else {
      context.go(Routes.summary(widget.sessionId));
    }
  }

  Future<void> _editValue(WorkoutState s, int ex, int i) async {
    final slot = s.exercises[ex].slots[i];
    await showSqSheet<void>(
      context,
      title: AppLocalizations.of(context).setN(i + 1),
      child: _EditSet(sessionId: widget.sessionId, ex: ex, index: i, initial: slot),
    );
  }

  Future<void> _pickType(int ex, int i, SetType current) async {
    final t = await showSqSheet<SetType>(
      context,
      title: AppLocalizations.of(context).setTypeTitle,
      child: _SetTypeSheet(current: current),
    );
    if (t != null && t != current) await _ctl.setType(ex, i, t);
  }

  Future<void> _pickExercise() async {
    final s = ref.read(workoutControllerProvider(widget.sessionId));
    if (s == null) return;
    final i = await showSqSheet<int>(
      context,
      title: AppLocalizations.of(context).exercisesTitle,
      child: _ExercisePicker(state: s),
    );
    if (i != null) _ctl.select(i);
  }

  /// F17-08 · Cambiar ejercicio: conserva las series hechas.
  Future<void> _swap(WorkoutState s) async {
    final l = AppLocalizations.of(context);
    final ex = s.exercise!;
    final pick = await showSqSheet<SwapChoice>(
      context,
      child: SwapSheet(
        exerciseId: ex.plan.exerciseId,
        exclude: {for (final e in s.exercises) e.plan.exerciseId},
      ),
    );
    if (pick == null || !mounted) return;
    unawaited(SqFeedback.cta());
    await _ctl.swap(s.current, pick.id, always: pick.always);
    if (!mounted) return;
    showSqToast(context, pick.always ? l.swapDoneAlways(pick.name) : l.swapDone(pick.name));
  }

  Future<void> _remove(int ex, int i) async {
    final l = AppLocalizations.of(context);
    final undo = await _ctl.removeSet(ex, i);
    if (!mounted) return;
    showSqToast(context, l.setDeleted, kind: SqToastKind.info, actionLabel: l.undo, onAction: undo);
  }

  Future<void> _menu(WorkoutState s) async {
    final l = AppLocalizations.of(context);
    final ex = s.exercise!;
    final pick = await showSqSheet<String>(
      context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: SqSpace.s,
        children: [
          SqSettingRow(
            icon: SqIcons.info,
            label: l.notes,
            value: ex.note.isEmpty ? null : ex.note,
            onTap: () => Navigator.pop(context, 'notes'),
          ),
          SqSettingRow(
            key: const Key('menu-warmup'),
            icon: SqIcons.energia,
            label: l.toolWarmup,
            onTap: () => Navigator.pop(context, 'warmup'),
          ),
          SqSettingRow(
            key: const Key('menu-plates'),
            icon: SqIcons.mancuerna,
            label: l.toolPlates,
            onTap: () => Navigator.pop(context, 'plates'),
          ),
          SqSettingRow(
            icon: SqIcons.check,
            label: l.finishWorkout,
            onTap: () => Navigator.pop(context, 'finish'),
          ),
          SqSettingRow(
            icon: SqIcons.cerrar,
            label: l.discardWorkout,
            onTap: () => Navigator.pop(context, 'discard'),
          ),
        ],
      ),
    );
    if (!mounted) return;
    switch (pick) {
      case 'notes':
        final note = await showSqSheet<String>(
          context,
          title: l.notes,
          child: _NotesSheet(initial: ex.note, exercise: ex.plan.name),
        );
        if (note != null) _ctl.setNote(s.current, note);
      case 'warmup':
        final work = ex.slots.where((x) => x.type.countsForStats).map((x) => x.kg);
        await context.push(
          Routes.toolWarmup(
            exerciseId: ex.plan.exerciseId,
            kg: work.isEmpty ? ex.suggestion.kg : work.reduce((a, b) => a > b ? a : b),
            reps: ex.suggestion.reps,
            sets: ex.slots.where((x) => x.type.countsForStats).length,
            sessionId: widget.sessionId,
          ),
        );
      case 'plates':
        final kg = ex.slots.isEmpty
            ? ex.suggestion.kg
            : ex.slots[ex.activeSlot < 0 ? ex.slots.length - 1 : ex.activeSlot].kg;
        await context.push(Routes.toolPlates(kg));
      case 'finish':
        await _finish(s);
      case 'discard':
        await ref.read(workoutRepositoryProvider).discard(widget.sessionId);
        ref.read(restTimerProvider.notifier).skip();
        if (mounted) context.go(Routes.today);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(workoutControllerProvider(widget.sessionId));
    final c = context.sq;
    final l = AppLocalizations.of(context);
    if (s == null || s.loading || s.exercise == null) {
      return Scaffold(
        backgroundColor: c.bgBase,
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final ex = s.exercise!;
    final rest = ref.watch(restTimerProvider);
    final active = ex.activeSlot;
    final nextEx = s.exercises.indexWhere((e) => !e.complete);
    final cta = s.allDone
        ? l.finishWorkout
        : ex.complete
        ? l.nextExercise
        : l.setDoneCta('${fmtKg(ex.slots[active].kg)} × ${ex.slots[active].reps}');

    return Scaffold(
      backgroundColor: c.bgBase,
      appBar: SqTopBar(
        title: s.title,
        onBack: () => context.canPop() ? context.pop() : context.go(Routes.today),
        actions: [
          SqIconButton(
            key: const Key('workout-gym'),
            icon: SqIcons.sol,
            size: 44,
            tooltip: l.gymMode,
            onPressed: () => context.push(Routes.gym(widget.sessionId)),
          ),
          SqIconButton(
            key: const Key('workout-menu'),
            icon: SqIcons.ajustes,
            size: 44,
            tooltip: l.workoutOptions,
            onPressed: () => _menu(s),
          ),
        ],
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(SqSpace.screen, 8, SqSpace.screen, 120),
            children: [
              SqLinearProgress(value: s.progress),
              const SizedBox(height: 14),
              _Elapsed(
                startedAt: s.startedAt,
                builder: (t) => Text(
                  l.exerciseOf(s.current + 1, s.exercises.length, t),
                  style: context.sqType.kicker.copyWith(color: c.accent),
                ),
              ),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: GestureDetector(
                      key: const Key('exercise-title'),
                      onTap: _pickExercise,
                      child: AnimatedSwitcher(
                        duration: context.reduceMotion ? Duration.zero : SqMotion.tab,
                        child: Text(
                          ex.plan.name.toUpperCase(),
                          key: ValueKey(s.current),
                          style: context.sqType.displayL.copyWith(fontSize: 44, height: 0.95),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  _ChangePill(
                    key: const Key('swap-pill'),
                    label: l.change,
                    onTap: ex.plan.position == null || ex.complete ? _pickExercise : () => _swap(s),
                  ),
                ],
              ),
              if (ex.plan.supersetGroup != null) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SqTag(l.supersetTag(ex.plan.supersetGroup!), kind: SqTagKind.sky),
                ),
              ],
              if (ex.offer != null && ex.doneCount == 0) ...[
                const SizedBox(height: 18),
                ProgressOfferCard(
                  key: ValueKey('offer-${s.current}'),
                  offer: ex.offer!,
                  onAccept: () async {
                    unawaited(SqFeedback.cta());
                    await _ctl.acceptOffer(s.current);
                  },
                  onIgnore: () async {
                    unawaited(SqFeedback.tap());
                    await _ctl.ignoreOffer(s.current);
                  },
                ),
              ],
              const SizedBox(height: 20),
              const _ColumnsHeader(),
              const SizedBox(height: 8),
              for (var i = 0; i < ex.slots.length; i++) ...[
                _SetRow(
                  key: ValueKey('${s.current}-$i-${ex.slots[i].loggedId}'),
                  index: i,
                  slot: ex.slots[i],
                  delta: ex.offer != null && ex.doneCount == 0 && !ex.slots[i].done
                      ? ex.offer!.delta
                      : null,
                  isActive: i == active,
                  onCheck: ex.slots[i].done ? null : () => _complete(s.current, i),
                  onEdit: () => _editValue(s, s.current, i),
                  onType: () => _pickType(s.current, i, ex.slots[i].type),
                  onKgDrag: ex.slots[i].done
                      ? null
                      : (d) => _ctl.setKg(s.current, i, (ex.slots[i].kg + 2.5 * d).clamp(0, 999)),
                  onDelete: () => _remove(s.current, i),
                ),
                if (s.rirFor == (s.current, i)) _RirCard(onPick: (r) => _ctl.setRir(r)),
              ],
              const SizedBox(height: 8),
              SqButton(
                label: l.addSet,
                icon: SqIcons.mas,
                size: SqButtonSize.m,
                variant: SqButtonVariant.ghost,
                onPressed: () => _ctl.addSet(s.current),
              ),
              const SizedBox(height: 4),
              Text(
                l.dragHint,
                textAlign: TextAlign.center,
                style: context.sqType.bodyM.copyWith(fontSize: 13, color: c.textMuted),
              ),
              if (rest != null) ...[const SizedBox(height: 16), _RestBanner(rest: rest)],
              if (ex.complete && nextEx >= 0 && nextEx != s.current) ...[
                const SizedBox(height: 16),
                Text(
                  l.upNext(s.exercises[nextEx].plan.name),
                  style: context.sqType.bodyM.copyWith(color: c.textSecondary),
                ),
              ],
            ],
          ),
          if (s.pr != null) ...[
            const Positioned.fill(child: SqConfetti()),
            Positioned(
              left: SqSpace.screen,
              right: SqSpace.screen,
              bottom: 96,
              child: _PrToast(pr: s.pr!, onTap: _ctl.dismissPr),
            ),
          ],
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(SqSpace.screen, 8, SqSpace.screen, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (ex.offer != null && ex.doneCount == 0) ...[
                Text(
                  l.progFoot(fmtKg(ex.offer!.fromKg)),
                  textAlign: TextAlign.center,
                  style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted),
                ),
                const SizedBox(height: 10),
              ],
              SqButton(
                label: cta,
                icon: s.allDone || !ex.complete ? SqIcons.check : SqIcons.chevron,
                onPressed: () => _primary(s),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Elapsed extends StatefulWidget {
  const _Elapsed({required this.startedAt, required this.builder});
  final DateTime startedAt;
  final Widget Function(String) builder;

  @override
  State<_Elapsed> createState() => _ElapsedState();
}

class _ElapsedState extends State<_Elapsed> {
  late final Timer _t = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));

  @override
  void dispose() {
    _t.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final d = RestTimer.clock().difference(widget.startedAt);
    final sec = d.inSeconds < 0 ? 0 : d.inSeconds;
    return widget.builder(fmtClock(sec));
  }
}

class _ChangePill extends StatelessWidget {
  const _ChangePill({required this.label, required this.onTap, super.key});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return SqPressable(
      onTap: onTap,
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: c.bgElevated,
          borderRadius: BorderRadius.circular(SqRadius.pill),
          border: Border.all(color: c.borderSubtle),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            SqIcon(SqIcons.intercambiar, size: 18, color: c.textSecondary),
            Text(label, style: context.sqType.bodyM.copyWith(fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}

class _ColumnsHeader extends StatelessWidget {
  const _ColumnsHeader();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final st = context.sqType.caps.copyWith(color: context.sq.textMuted);
    return Row(
      children: [
        SizedBox(width: 60, child: Text(l.colSet, style: st)),
        Expanded(
          flex: 108,
          child: Text(l.colKg, style: st, textAlign: TextAlign.center),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 80,
          child: Text(l.colReps, style: st, textAlign: TextAlign.center),
        ),
        const SizedBox(width: 10),
        const SizedBox(width: 60),
      ],
    );
  }
}

class _SetRow extends StatelessWidget {
  const _SetRow({
    required this.index,
    required this.slot,
    required this.isActive,
    required this.onCheck,
    required this.onEdit,
    required this.onType,
    required this.onKgDrag,
    required this.onDelete,
    this.delta,
    super.key,
  });

  final double? delta;
  final int index;
  final SetSlot slot;
  final bool isActive;
  final VoidCallback? onCheck;
  final VoidCallback onEdit;
  final VoidCallback onType;
  final ValueChanged<int>? onKgDrag;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final done = slot.done;
    final pr = slot.isPr;
    final (Color bg, Color? border) = pr
        ? (c.accent, null)
        : isActive
        ? (c.bgElevated, c.accent)
        : (done ? c.bgSurface : c.bgSurface, null);
    final fg = pr ? c.textOnAccent : c.textPrimary;
    final boxBg = pr ? c.bgBase.withValues(alpha: 0.12) : (isActive ? c.bgBase : c.bgElevated);
    final valueFg = pr
        ? c.textOnAccent
        : (!done && slot.suggested ? c.accent : (done || isActive ? c.textPrimary : c.textMuted));
    final sub = done
        ? (slot.rir != null ? l.rirN(slot.rir!) : (pr ? l.prRow : l.doneLabel))
        : slot.previous != null
        ? l.previousSet('${fmtKg(slot.previous!.kg)} × ${slot.previous!.reps}')
        : (slot.suggested ? l.suggestedLabel : l.firstTime);

    final row = AnimatedContainer(
      duration: SqMotion.tab,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: border == null ? null : Border.all(color: border, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Semantics(
                button: true,
                label: l.setTypeOf(index + 1),
                child: GestureDetector(
                  key: Key('set-type-$index'),
                  onTap: onType,
                  child: SizedBox(
                    width: 46,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: SetBadge(number: index + 1, type: slot.type, active: isActive || pr),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 108,
                child: ValueBox(
                  text: fmtKg(slot.kg),
                  background: boxBg,
                  foreground: valueFg,
                  onTap: onEdit,
                  onDrag: onKgDrag,
                  semanticLabel: '${fmtKg(slot.kg)} kg',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 80,
                child: ValueBox(
                  text: '${slot.reps}',
                  background: boxBg,
                  foreground: valueFg,
                  onTap: onEdit,
                  semanticLabel: '${slot.reps} reps',
                ),
              ),
              const SizedBox(width: 10),
              CheckBox60(
                state: pr ? 'pr' : (done ? 'done' : (isActive ? 'active' : 'empty')),
                onTap: onCheck,
                semanticLabel: l.markSet(index + 1),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 46),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    sub,
                    style: context.sqType.bodyM.copyWith(
                      fontSize: 13,
                      color: delta != null
                          ? c.textMuted
                          : pr
                          ? fg
                          : (slot.suggested && !done ? c.accent : c.textMuted),
                    ),
                  ),
                ),
                if (delta != null) ...[
                  SqIcon(SqIcons.progreso, size: 14, color: c.accent),
                  const SizedBox(width: 28),
                  Text(
                    l.progDelta('${delta! > 0 ? '+' : '−'}${fmtKg(delta!.abs())}'),
                    style: context.sqType.bodyM.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: c.accent,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
    return Dismissible(
      key: ValueKey('dis-$index-${slot.loggedId}'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        margin: const EdgeInsets.only(bottom: 8),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(color: c.danger, borderRadius: BorderRadius.circular(14)),
        child: Text(l.delete.toUpperCase(), style: context.sqType.button.copyWith(fontSize: 16)),
      ),
      child: row,
    );
  }
}

class _RirCard extends StatelessWidget {
  const _RirCard({required this.onPick});
  final ValueChanged<int?> onPick;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    return SqEnter(
      child: SqCard(
        padding: const EdgeInsets.all(14),
        color: c.bgElevated,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(l.rirQuestion, style: context.sqType.kicker)),
                Text(l.optional, style: context.sqType.bodyM.copyWith(color: c.textMuted)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              spacing: 6,
              children: [
                for (final r in [0, 1, 2, 3, 4])
                  Expanded(
                    child: _RirChip(
                      key: Key('rir-$r'),
                      label: r == 4 ? '4+' : '$r',
                      onTap: () => onPick(r),
                    ),
                  ),
                _RirChip(label: l.skip, onTap: () => onPick(null), wide: true),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RestBanner extends ConsumerWidget {
  const _RestBanner({required this.rest});
  final RestState rest;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final t = ref.read(restTimerProvider.notifier);
    return SqEnter(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: c.bgBrand, borderRadius: BorderRadius.circular(18)),
        child: Row(
          children: [
            SqRing(
              progress: 1 - rest.progress,
              size: 64,
              stroke: 7,
              color: c.accent,
              track: c.bgBase.withValues(alpha: 0.3),
              child: SqIcon(SqIcons.descanso, color: c.accent),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.restLabel, style: context.sqType.kicker.copyWith(color: c.accent)),
                  Text(
                    fmtClock(rest.remainingSec),
                    style: context.sqType.displayL.copyWith(fontSize: 40, height: 1),
                  ),
                  Text(
                    l.restNext(rest.next),
                    style: context.sqType.bodyM.copyWith(color: c.textSecondary, fontSize: 13),
                  ),
                ],
              ),
            ),
            Column(
              spacing: 6,
              children: [
                SqButton(
                  label: '+15S',
                  expand: false,
                  size: SqButtonSize.s,
                  onPressed: () => t.add(15),
                ),
                SqButton(
                  label: l.skipRest,
                  expand: false,
                  size: SqButtonSize.s,
                  variant: SqButtonVariant.ghost,
                  onPressed: t.skip,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PrToast extends StatelessWidget {
  const _PrToast({required this.pr, required this.onTap});
  final PrNotice pr;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final h = pr.headline;
    final big = switch (h.kind) {
      PrKind.e1rm => l.prE1rm(fmtKg(h.value)),
      PrKind.maxKg => l.prMaxKg(fmtKg(h.value)),
      PrKind.repsAtKg => l.prRepsAt(h.value.round(), fmtKg(h.kg ?? pr.kg)),
    };
    return SqEnter(
      child: Semantics(
        liveRegion: true,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 112),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: c.accent, borderRadius: BorderRadius.circular(20)),
            child: Row(
              children: [
                SqIcon(SqIcons.trofeo, size: 44, color: c.textOnAccent),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l.prTitle,
                        style: context.sqType.displayM.copyWith(color: c.textOnAccent),
                      ),
                      Text(big, style: context.sqType.kicker.copyWith(color: c.textOnAccent)),
                      if (h.previous != null)
                        Text(
                          l.prDelta(fmtKg(h.delta), '${fmtKg(pr.kg)} × ${pr.reps}'),
                          style: context.sqType.bodyM.copyWith(color: c.textOnAccent, fontSize: 13),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EditSet extends ConsumerStatefulWidget {
  const _EditSet({
    required this.sessionId,
    required this.ex,
    required this.index,
    required this.initial,
  });
  final String sessionId;
  final int ex;
  final int index;
  final SetSlot initial;

  @override
  ConsumerState<_EditSet> createState() => _EditSetState();
}

class _EditSetState extends ConsumerState<_EditSet> {
  late double kg = widget.initial.kg;
  late int reps = widget.initial.reps;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final ctl = ref.read(workoutControllerProvider(widget.sessionId).notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SqSpace.m,
      children: [
        SqStepper(
          label: l.colKg,
          value: kg,
          step: 2.5,
          max: 999,
          unit: 'kg',
          onChanged: (v) => setState(() => kg = v),
        ),
        SqStepper(
          label: l.colReps,
          value: reps.toDouble(),
          max: 100,
          onChanged: (v) => setState(() => reps = v.round()),
        ),
        const SizedBox(height: 4),
        SqButton(
          label: l.save,
          onPressed: () {
            ctl
              ..setKg(widget.ex, widget.index, kg)
              ..setReps(widget.ex, widget.index, reps);
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}

class _SetTypeSheet extends StatelessWidget {
  const _SetTypeSheet({required this.current});
  final SetType current;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    String title(SetType t) => switch (t) {
      SetType.normal => l.setTypeNormal,
      SetType.warmup => l.setTypeWarmup,
      SetType.failure => l.setTypeFailure,
      SetType.drop => l.setTypeDrop,
    };
    String body(SetType t) => switch (t) {
      SetType.normal => l.setTypeNormalBody,
      SetType.warmup => l.setTypeWarmupBody,
      SetType.failure => l.setTypeFailureBody,
      SetType.drop => l.setTypeDropBody,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SqSpace.s,
      children: [
        for (final t in SetType.values)
          SqCard(
            onTap: () => Navigator.pop(context, t),
            color: t == current ? c.bgRaised : c.bgElevated,
            borderColor: t == current ? c.accent : null,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                SetBadge(number: 1, type: t, active: t == SetType.normal),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title(t),
                        style: context.sqType.bodyL.copyWith(fontWeight: FontWeight.w800),
                      ),
                      Text(body(t), style: context.sqType.bodyM.copyWith(color: c.textMuted)),
                    ],
                  ),
                ),
                if (t == current) SqIcon(SqIcons.check, color: c.accent),
              ],
            ),
          ),
        Text(
          l.setTypeFooter,
          textAlign: TextAlign.center,
          style: context.sqType.bodyM.copyWith(color: c.textMuted, fontSize: 13),
        ),
      ],
    );
  }
}

class _NotesSheet extends StatefulWidget {
  const _NotesSheet({required this.initial, required this.exercise});
  final String initial;
  final String exercise;

  @override
  State<_NotesSheet> createState() => _NotesSheetState();
}

class _NotesSheetState extends State<_NotesSheet> {
  late final _tc = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _tc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: SqSpace.m,
        children: [
          Text(widget.exercise, style: context.sqType.bodyM.copyWith(color: context.sq.textMuted)),
          TextField(
            controller: _tc,
            autofocus: true,
            minLines: 3,
            maxLines: 6,
            maxLength: 500,
            decoration: InputDecoration(hintText: l.notesHint),
          ),
          SqButton(label: l.save, onPressed: () => Navigator.pop(context, _tc.text.trim())),
        ],
      ),
    );
  }
}

class _ExercisePicker extends StatelessWidget {
  const _ExercisePicker({required this.state});
  final WorkoutState state;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.6),
      child: ListView(
        shrinkWrap: true,
        children: [
          for (var i = 0; i < state.exercises.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SqCard(
                onTap: () => Navigator.pop(context, i),
                borderColor: i == state.current ? c.accent : null,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        state.exercises[i].plan.name,
                        style: context.sqType.bodyL.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    Text(
                      '${state.exercises[i].doneCount}/${state.exercises[i].slots.length}',
                      style: context.sqType.title.copyWith(
                        color: state.exercises[i].complete ? c.accent : c.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _FinishBody extends StatelessWidget {
  const _FinishBody({required this.done, required this.total});
  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SqSpace.m,
      children: [
        Text(
          l.finishBody(done, total),
          style: context.sqType.bodyL.copyWith(color: context.sq.textSecondary),
        ),
        SqButton(label: l.finishConfirm, onPressed: () => Navigator.pop(context, true)),
        SqButton(
          label: l.keepGoing,
          variant: SqButtonVariant.ghost,
          onPressed: () => Navigator.pop(context, false),
        ),
      ],
    );
  }
}

class _RirChip extends StatelessWidget {
  const _RirChip({required this.label, required this.onTap, this.wide = false, super.key});
  final String label;
  final VoidCallback onTap;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return SqPressable(
      onTap: () {
        SqFeedback.tap();
        onTap();
      },
      child: Container(
        height: 40,
        padding: wide ? const EdgeInsets.symmetric(horizontal: 12) : EdgeInsets.zero,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: c.bgRaised,
          borderRadius: BorderRadius.circular(SqRadius.pill),
          border: Border.all(color: c.borderStrong),
        ),
        child: Text(
          label,
          style: wide
              ? context.sqType.bodyM.copyWith(fontWeight: FontWeight.w700)
              : context.sqType.title.copyWith(fontSize: 20),
        ),
      ),
    );
  }
}
