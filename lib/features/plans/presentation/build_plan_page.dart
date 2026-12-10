import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../injuries/data/injury_repository.dart';
import '../../injuries/presentation/injury_widgets.dart';
import '../../onboarding/data/profile_repository.dart';
import '../data/plan_repository.dart';
import '../domain/plan_builder.dart';
import 'equipment_picker.dart';
import 'plan_labels.dart';
import 'plans_pages.dart' show planDisplayName;

/// F11-10 (Fase 7C) · «Tu plan»: el generador arma el plan con tu objetivo,
/// nivel, días, equipo y molestias. Cada ejercicio se puede cambiar (⇄) por
/// otro del mismo movimiento antes de empezar.
class BuildPlanPage extends ConsumerStatefulWidget {
  const BuildPlanPage({super.key});

  @override
  ConsumerState<BuildPlanPage> createState() => _BuildPlanPageState();
}

class _BuildPlanPageState extends ConsumerState<BuildPlanPage> {
  PlanRequest? _req;
  GeneratedPlan? _plan;
  bool _busy = false;

  /// Petición inicial desde el perfil (días 2–6) y tus molestias.
  PlanRequest? _initial() {
    final p = ref.read(profileProvider).value;
    final marks = ref.read(injuriesProvider).value;
    if (p == null || marks == null) return null;
    return PlanRequest(
      goal: p.goal,
      level: p.level,
      daysPerWeek: p.daysPerWeek.clamp(2, 6),
      equipment: p.equipmentProfile,
      injuries: marks,
    );
  }

  void _apply(PlanBuilder b, PlanRequest r) => setState(() {
    _req = r;
    _plan = b.build(r);
  });

  Future<T?> _pick<T>(String title, List<(T, String, String?)> options, T current) =>
      showSqSheet<T>(
        context,
        title: title,
        child: Builder(
          builder: (ctx) => Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 10,
            children: [
              for (final (v, t, sub) in options)
                SqOptionCard(
                  key: Key('build-opt-$v'),
                  title: t,
                  subtitle: sub,
                  selected: v == current,
                  onTap: () => Navigator.pop(ctx, v),
                ),
            ],
          ),
        ),
      );

  Future<void> _swap(PlanBuilder b, int day, int index) async {
    final l = AppLocalizations.of(context);
    final plan = _plan!;
    final entry = plan.days[day].entries[index];
    final alts = b.alternatives(plan, day, entry);
    final names = ref.read(exerciseNamesProvider).value ?? const {};
    final picked = await showSqSheet<String>(
      context,
      title: l.planBuildSwapTitle,
      child: Builder(
        builder: (ctx) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            Text(
              alts.isEmpty ? l.planBuildNoAlternatives : l.planBuildSwapHint,
              style: ctx.sqType.bodyM.copyWith(color: ctx.sq.textSecondary),
            ),
            for (final id in alts)
              SqOptionCard(
                key: Key('build-alt-$id'),
                title: names[id] ?? id,
                selected: false,
                onTap: () => Navigator.pop(ctx, id),
              ),
          ],
        ),
      ),
    );
    if (picked != null && mounted) setState(() => _plan = b.swap(_plan!, day, index, picked));
  }

  Future<void> _start() async {
    final l = AppLocalizations.of(context);
    final repo = ref.read(planRepositoryProvider);
    final act = await repo.activeEnrollment();
    if (act != null && mounted) {
      final other = await repo.plan(act.planId);
      if (!mounted) return;
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l.planSwitchTitle),
          content: Text(l.planSwitchBody(planDisplayName(l, other))),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
            TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.planSwitchOk)),
          ],
        ),
      );
      if (ok != true) return;
    }
    setState(() => _busy = true);
    final plan = _plan!;
    final id = await repo.saveGenerated(
      plan,
      name: l.planMineName(plan.days.length),
      dayLabel: (k) => planDayLabel(l, k),
    );
    await repo.enroll(id);
    unawaited(SqFeedback.cta());
    ref
      ..invalidate(activePlanProvider)
      ..invalidate(plansProvider)
      ..invalidate(planExercisesProvider);
    if (mounted) context.go(Routes.activePlan);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final builder = ref.watch(planBuilderProvider).value;
    ref
      ..watch(profileProvider)
      ..watch(injuriesProvider);
    final names = ref.watch(exerciseNamesProvider).value ?? const {};
    if (builder != null && _req == null) {
      final r = _initial();
      if (r != null) {
        _req = r;
        _plan = builder.build(r);
      }
    }
    final req = _req;
    final plan = _plan;
    if (builder == null || req == null || plan == null) return const Scaffold();

    final warnings = plan.warnings.map((w) => planWarningText(l, w)).toSet().toList();
    final zones = {for (final m in req.injuries) l.zoneLower(m.zone)}.join(', ');
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(SqSpace.screen, 8, SqSpace.screen, 16),
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SqIconButton(
                      icon: SqIcons.atras,
                      size: 44,
                      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                      onPressed: () => context.pop(),
                    ),
                  ),
                  const SizedBox(height: 4),
                  SqPageHeader(kicker: l.planBuildKicker, title: l.planBuildTitle),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      SqChip(
                        key: const Key('build-goal'),
                        label: goalLabel(l, req.goal),
                        selected: true,
                        onTap: () async {
                          final v = await _pick(l.planBuildGoal, [
                            for (final g in const ['fuerza', 'musculo', 'constancia', 'grasa'])
                              (g, goalLabel(l, g), null),
                          ], req.goal);
                          if (v != null) _apply(builder, req.copyWith(goal: v));
                        },
                      ),
                      SqChip(
                        key: const Key('build-level'),
                        label: levelLabel(l, req.level),
                        selected: true,
                        onTap: () async {
                          final v = await _pick(l.planBuildLevel, [
                            for (final lv in const ['principiante', 'intermedio', 'avanzado'])
                              (lv, levelLabel(l, lv), null),
                          ], req.level);
                          if (v != null) _apply(builder, req.copyWith(level: v));
                        },
                      ),
                      SqChip(
                        key: const Key('build-days'),
                        label: l.planBuildDaysValue(req.days),
                        selected: true,
                        onTap: () async {
                          final v = await _pick(l.planBuildDays, [
                            for (var d = 2; d <= 6; d++) (d, l.planBuildDaysValue(d), null),
                          ], req.days);
                          if (v != null) _apply(builder, req.copyWith(daysPerWeek: v));
                        },
                      ),
                      SqChip(
                        key: const Key('build-equipment'),
                        label: equipmentLabel(l, req.equipment),
                        selected: true,
                        onTap: () async {
                          final v = await showEquipmentSheet(context, req.equipment);
                          if (v == null) return;
                          _apply(builder, req.copyWith(equipment: v));
                          await ref.read(profileRepositoryProvider).setEquipment(v);
                        },
                      ),
                    ],
                  ),
                  if (zones.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: SqTag(
                        l.planBuildCaring(zones),
                        key: const Key('build-caring'),
                        kind: SqTagKind.moss,
                      ),
                    ),
                  ],
                  if (warnings.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    SqCard(
                      key: const Key('build-warnings'),
                      borderColor: c.borderSubtle,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 6,
                        children: [
                          Row(
                            spacing: 8,
                            children: [
                              SqIcon(SqIcons.info, color: c.accent, size: 18),
                              Text(l.planBuildWarnTitle, style: context.sqType.caps),
                            ],
                          ),
                          for (final w in warnings)
                            Text(w, style: context.sqType.bodyM.copyWith(color: c.textSecondary)),
                        ],
                      ),
                    ),
                  ],
                  for (final (di, d) in plan.days.indexed) ...[
                    const SizedBox(height: 18),
                    SqSectionLabel('${l.weekdayShort(d.weekday)} · ${planDayLabel(l, d.key)}'),
                    const SizedBox(height: 8),
                    SqCard(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      child: Column(
                        children: [
                          for (final (ei, e) in d.entries.indexed)
                            _EntryRow(
                              key: Key('build-entry-$di-$ei'),
                              name: names[e.exerciseId] ?? e.exerciseId,
                              sets: planSetsLabel(
                                l,
                                e,
                                timed: builder.meta(e.exerciseId)?.timed ?? false,
                              ),
                              swapKey: Key('build-swap-$di-$ei'),
                              onSwap: () => _swap(builder, di, ei),
                            ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(SqSpace.screen, 0, SqSpace.screen, 16),
              child: SqButton(
                key: const Key('build-start'),
                label: l.planBuildStart,
                loading: _busy,
                onPressed: _busy ? null : _start,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EntryRow extends StatelessWidget {
  const _EntryRow({
    required this.name,
    required this.sets,
    required this.swapKey,
    required this.onSwap,
    super.key,
  });

  final String name;
  final String sets;
  final Key swapKey;
  final VoidCallback onSwap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.sqType.bodyM.copyWith(fontWeight: FontWeight.w700),
              ),
              Text(
                sets,
                style: context.sqType.bodyM.copyWith(color: c.textSecondary, fontSize: 13),
              ),
            ],
          ),
        ),
        SqIconButton(
          key: swapKey,
          icon: SqIcons.intercambiar,
          size: 44,
          tooltip: l.planBuildSwapTooltip,
          onPressed: onSwap,
        ),
      ],
    );
  }
}
