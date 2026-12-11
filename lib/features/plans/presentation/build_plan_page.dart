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
import 'build_plan_day_page.dart';
import 'equipment_picker.dart';
import 'plan_labels.dart';
import 'plan_widgets.dart';
import 'plans_pages.dart' show planDisplayName;

/// F11-10 / F23-03 (Fase 7C) · «Tu plan»: el generador arma el plan con tu objetivo, nivel,
/// días, equipo y molestias. Los 4 chips se cambian en hojas; cada día abre su detalle
/// (F23-06) donde cada ejercicio se puede cambiar (⇄) por otro del mismo patrón.
class BuildPlanPage extends ConsumerStatefulWidget {
  const BuildPlanPage({super.key});

  @override
  ConsumerState<BuildPlanPage> createState() => _BuildPlanPageState();
}

class _BuildPlanPageState extends ConsumerState<BuildPlanPage> {
  PlanRequest? _req;
  GeneratedPlan? _plan;

  /// El detalle del día escucha este valor para ver los cambios al instante.
  ValueNotifier<GeneratedPlan>? _live;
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

  void _setPlan(GeneratedPlan plan) {
    setState(() => _plan = plan);
    if (_live == null) {
      _live = ValueNotifier(plan);
    } else {
      _live!.value = plan;
    }
  }

  void _apply(PlanBuilder b, PlanRequest r) {
    _req = r;
    _setPlan(b.build(r));
  }

  @override
  void dispose() {
    _live?.dispose();
    super.dispose();
  }

  /// Hoja de opciones simples (objetivo, nivel): al tocar una se elige y se cierra.
  Future<T?> _pick<T>({
    required String what,
    required String title,
    required List<(T, String)> options,
    required T current,
  }) {
    final l = AppLocalizations.of(context);
    return showPlanSheet<T>(
      context,
      kicker: l.planSheetKicker(what),
      title: title,
      body: (ctx) => Column(
        spacing: 10,
        children: [
          for (final (v, t) in options)
            SqOptionCard(
              key: Key('build-opt-$v'),
              title: t,
              selected: v == current,
              onTap: () => Navigator.pop(ctx, v),
            ),
        ],
      ),
    );
  }

  /// F23-05 · ¿Cuántos días?: chips 2–6 y la lista de divisiones; LISTO confirma.
  Future<int?> _pickDays(int current) {
    final l = AppLocalizations.of(context);
    var picked = current;
    return showPlanSheet<int>(
      context,
      kicker: l.planSheetKicker(l.planSheetDaysKicker),
      title: l.planSheetDaysTitle,
      body: (ctx) => StatefulBuilder(
        builder: (ctx, setState) {
          final c = ctx.sq;
          return Column(
            spacing: 16,
            children: [
              Row(
                spacing: 8,
                children: [
                  for (var d = 2; d <= 6; d++)
                    Expanded(
                      child: SqPressable(
                        key: Key('build-days-$d'),
                        onTap: () => setState(() => picked = d),
                        child: Container(
                          height: 56,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: picked == d ? c.accent : c.bgRaised,
                            borderRadius: BorderRadius.circular(999),
                            border: picked == d ? null : Border.all(color: c.borderSubtle),
                          ),
                          child: Text(
                            '$d',
                            style: ctx.sqType.bodyM.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                              color: picked == d ? c.textOnAccent : c.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              Column(
                spacing: 6,
                children: [
                  for (var d = 2; d <= 6; d++)
                    Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: c.bgRaised,
                        borderRadius: BorderRadius.circular(12),
                        border: picked == d ? Border.all(width: 2) : null,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            l.planDaysCount(d),
                            style: ctx.sqType.bodyM.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: picked == d ? c.accent : c.textPrimary,
                            ),
                          ),
                          Flexible(
                            child: Text(
                              planSplitLabel(l, d),
                              overflow: TextOverflow.ellipsis,
                              style: ctx.sqType.bodyM.copyWith(
                                fontSize: 13,
                                color: c.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
      footer: Builder(
        builder: (ctx) => SqButton(
          key: const Key('build-sheet-done'),
          label: l.planSheetDone,
          onPressed: () => Navigator.pop(ctx, picked),
        ),
      ),
    );
  }

  void _swapAndApply(PlanBuilder b, int day, int index, String id) =>
      _setPlan(b.swap(_plan!, day, index, id));

  Future<void> _openDay(PlanBuilder b, int day) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => BuildPlanDayPage(
          plan: _live!,
          builder: b,
          dayIndex: day,
          onSwap: (d, i, id) => _swapAndApply(b, d, i, id),
        ),
      ),
    );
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
    final id = await repo.saveGenerated(plan, name: l.planMineName(plan.days.length));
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
    final counts = ref.watch(equipmentCountsProvider).value ?? const <String, int>{};
    if (builder != null && _req == null) {
      final r = _initial();
      if (r != null) {
        _req = r;
        _plan = builder.build(r);
        _live = ValueNotifier(_plan!);
      }
    }
    final req = _req;
    final plan = _plan;
    if (builder == null || req == null || plan == null) return const Scaffold();

    final warnings = plan.warnings.map((w) => planWarningText(l, w)).toSet().toList();
    final zonesLong = {
      for (final m in req.injuries) l.zoneName(m.zone, long: true).toLowerCase(),
    }.join(', ');
    final zonesBase = {for (final m in req.injuries) l.zoneLower(m.zone)}.join(', ');
    final nextEquip = switch (req.equipment) {
      EquipmentProfiles.casa => EquipmentProfiles.mancuernas,
      EquipmentProfiles.mancuernas => EquipmentProfiles.gym,
      _ => null,
    };
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(SqSpace.screen, 8, SqSpace.screen, 24),
                children: [
                  PlanTopBar(hint: l.planBuildChipHint, onBack: () => context.pop()),
                  const SizedBox(height: 14),
                  PlanHeader(kicker: l.planBuildKickerWeeks(8), title: l.planBuildTitle),
                  const SizedBox(height: 14),
                  Row(
                    spacing: 10,
                    children: [
                      Expanded(
                        child: PlanChipTile(
                          key: const Key('build-goal'),
                          label: l.planBuildGoal,
                          value: goalLabel(l, req.goal),
                          onTap: () async {
                            final v = await _pick<String>(
                              what: l.planBuildGoal,
                              title: l.planSheetGoalTitle,
                              options: [
                                for (final g in const ['fuerza', 'musculo', 'constancia', 'grasa'])
                                  (g, goalLabel(l, g)),
                              ],
                              current: req.goal,
                            );
                            if (v != null) _apply(builder, req.copyWith(goal: v));
                          },
                        ),
                      ),
                      Expanded(
                        child: PlanChipTile(
                          key: const Key('build-level'),
                          label: l.planBuildLevel,
                          value: levelLabel(l, req.level),
                          onTap: () async {
                            final v = await _pick<String>(
                              what: l.planBuildLevel,
                              title: l.planSheetLevelTitle,
                              options: [
                                for (final lv in const ['principiante', 'intermedio', 'avanzado'])
                                  (lv, levelLabel(l, lv)),
                              ],
                              current: req.level,
                            );
                            if (v != null) _apply(builder, req.copyWith(level: v));
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    spacing: 10,
                    children: [
                      Expanded(
                        child: PlanChipTile(
                          key: const Key('build-days'),
                          label: l.planBuildDays,
                          value: l.planBuildDaysPerWeek(req.days),
                          onTap: () async {
                            final v = await _pickDays(req.days);
                            if (v != null) _apply(builder, req.copyWith(daysPerWeek: v));
                          },
                        ),
                      ),
                      Expanded(
                        child: PlanChipTile(
                          key: const Key('build-equipment'),
                          label: l.planBuildEquipment,
                          value: equipmentLabel(l, req.equipment),
                          onTap: () async {
                            final v = await showEquipmentSheet(
                              context,
                              req.equipment,
                              counts: counts,
                            );
                            if (v == null) return;
                            _apply(builder, req.copyWith(equipment: v));
                            await ref.read(profileRepositoryProvider).setEquipment(v);
                          },
                        ),
                      ),
                    ],
                  ),
                  if (zonesLong.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    PlanInjuryCard(
                      key: const Key('build-caring'),
                      title: l.planBuildCaring(zonesLong),
                      subtitle: l.planBuildCaringSub(zonesBase),
                      onTap: () => context.push(Routes.injuries),
                    ),
                  ],
                  if (warnings.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    _WarningCard(
                      key: const Key('build-warnings'),
                      title: l.planBuildWarnCardTitle(
                        equipmentLabel(l, req.equipment).toLowerCase(),
                      ),
                      body: l.planBuildWarnCardBody,
                      bullets: warnings,
                      actionLabel: nextEquip == null
                          ? null
                          : l.planBuildUseEquip(equipmentLabel(l, nextEquip).toUpperCase()),
                      onAction: nextEquip == null
                          ? null
                          : () async {
                              _apply(builder, req.copyWith(equipment: nextEquip));
                              await ref.read(profileRepositoryProvider).setEquipment(nextEquip);
                            },
                    ),
                  ],
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l.planBuildWeekHeader(planSplitLabel(l, req.days)).toUpperCase(),
                        style: context.sqType.caps.copyWith(color: c.textSecondary),
                      ),
                      Text(
                        l.planBuildProgress(l.localeName == 'es' ? '2,5' : '2.5'),
                        style: context.sqType.bodyM.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: c.accent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  for (final (di, d) in plan.days.indexed) ...[
                    if (di > 0) const SizedBox(height: 8),
                    PlanWeekDayRow(
                      key: Key('build-day-$di'),
                      letter: l.weekdayShort(d.weekday),
                      title: planDayLabel(l, d.key),
                      meta: _dayMeta(l, builder, plan, d),
                      onTap: () => _openDay(builder, di),
                    ),
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(SqSpace.screen, 0, SqSpace.screen, 24),
              child: SqButton(
                key: const Key('build-start'),
                label: warnings.isNotEmpty ? l.planBuildStartAsIs : l.planBuildStart,
                loading: _busy,
                onPressed: _busy ? null : _start,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _dayMeta(AppLocalizations l, PlanBuilder b, GeneratedPlan plan, GeneratedDay d) {
    final base = l.planDayMeta(d.entries.length, d.estimatedMinutes);
    final zones = planDayCareZones(b, plan, d);
    return zones.isEmpty ? base : '$base · ${l.planDayCare(l.zoneLower(zones.first))}';
  }
}

/// Aviso de equipo insuficiente (Figma F23-10): título, explicación, puntos ember y acción.
class _WarningCard extends StatelessWidget {
  const _WarningCard({
    required this.title,
    required this.body,
    required this.bullets,
    super.key,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String body;
  final List<String> bullets;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.borderStrong),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Row(
            spacing: 10,
            children: [
              SqIcon(SqIcons.info, color: c.accent, size: 20),
              Expanded(
                child: Text(
                  title,
                  style: context.sqType.bodyM.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: c.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          Text(
            body,
            style: context.sqType.bodyM.copyWith(
              fontSize: 13,
              height: 19 / 13,
              color: c.textSecondary,
            ),
          ),
          for (final b in bullets)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(color: c.ember, shape: BoxShape.circle),
                  ),
                ),
                Expanded(
                  child: Text(
                    b,
                    style: context.sqType.bodyM.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: c.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          if (actionLabel != null)
            SqButton(
              key: const Key('build-use-equip'),
              label: actionLabel!,
              variant: SqButtonVariant.secondary,
              size: SqButtonSize.m,
              onPressed: onAction,
            ),
        ],
      ),
    );
  }
}
