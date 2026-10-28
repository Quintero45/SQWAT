import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/app_database.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../workout/data/workout_repository.dart';
import '../../workout/domain/progression.dart';
import '../data/plan_repository.dart';
import '../domain/plan_models.dart';

String _deloadWeeks(AppLocalizations l, List<int> weeks) => weeks.length <= 1
    ? weeks.join()
    : '${weeks.sublist(0, weeks.length - 1).join(', ')}${l.and}${weeks.last}';

/// F11-01 · Lista de planes.
class PlansPage extends ConsumerWidget {
  const PlansPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final plans = ref.watch(plansProvider).value ?? const [];
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(SqSpace.screen, 24, SqSpace.screen, 24),
          children: [
            SqPageHeader(kicker: l.plansKicker, title: l.plansTitle),
            const SizedBox(height: 16),
            for (final (i, p) in plans.indexed) ...[
              SqStagger(
                index: i,
                child: _PlanCard(
                  key: Key('plan-${p.plan.id}'),
                  item: p,
                  onTap: () => context.go(p.active ? Routes.activePlan : Routes.plan(p.plan.id)),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({required this.item, required this.onTap, super.key});

  final PlanListItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final active = item.active;
    final fg = active ? c.textOnAccent : c.textPrimary;
    final tag = active
        ? SqTag(l.planActiveTag, kind: SqTagKind.ink)
        : item.plan.tag == 'popular'
        ? SqTag(l.planTagPopular)
        : null;
    return Material(
      color: active ? c.accent : c.bgElevated,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          unawaited(SqFeedback.tap());
          onTap();
        },
        child: Container(
          constraints: const BoxConstraints(minHeight: 112),
          padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: active ? null : Border.all(color: c.borderSubtle),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (tag != null) ...[
                      tag,
                      const SizedBox(height: 8),
                    ] else
                      const SizedBox(height: 30),
                    Text(
                      item.plan.name.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.sqType.displayM.copyWith(color: fg, fontSize: 28),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l.planMeta(item.plan.daysPerWeek, fmtKg(item.progression.incrementKg)),
                            style: context.sqType.bodyM.copyWith(
                              color: active ? fg : c.textSecondary,
                            ),
                          ),
                        ),
                        if (active)
                          SizedBox(
                            width: 110,
                            child: SqLinearProgress(
                              value: item.activeWeek! / item.plan.weeks,
                              color: c.textOnAccent,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              if (!active) SqIcon(SqIcons.chevron, color: c.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}

/// Divide "Full body 3 días" en ("FULL BODY", "3 DÍAS") como el título de F11-02.
(String, String?) splitPlanName(String name) {
  final m = RegExp(r'^(.*?)\s+(\d+\s+\S+)$').firstMatch(name);
  return m == null ? (name, null) : (m.group(1)!, m.group(2));
}

/// F11-02 · Detalle de plan.
class PlanDetailPage extends ConsumerWidget {
  const PlanDetailPage({required this.planId, super.key});

  final String planId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final d = ref.watch(planDetailProvider(planId)).value;
    if (d == null) return const Scaffold();
    final (top, bottom) = splitPlanName(d.plan.name);
    final deload = [
      for (final w in d.weeks)
        if (w.isDeload) w.idx,
    ];
    final pr = d.progression;
    Future<void> start() async {
      final repo = ref.read(planRepositoryProvider);
      final act = await repo.activeEnrollment();
      if (act != null && act.planId != planId && context.mounted) {
        final other = await repo.plan(act.planId);
        if (!context.mounted) return;
        final ok = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l.planSwitchTitle),
            content: Text(l.planSwitchBody(other.name)),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
              TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.planSwitchOk)),
            ],
          ),
        );
        if (ok != true) return;
      }
      if (act?.planId != planId) await repo.enroll(planId);
      unawaited(SqFeedback.cta());
      ref
        ..invalidate(activePlanProvider)
        ..invalidate(plansProvider);
      if (context.mounted) context.go(Routes.activePlan);
    }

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
                  Row(
                    children: [
                      SqTag(
                        l.planWeeksDays(d.plan.weeks, d.plan.daysPerWeek),
                        kind: SqTagKind.moss,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(top.toUpperCase(), style: context.sqType.displayL.copyWith(height: 1)),
                  if (bottom != null)
                    Text(
                      bottom.toUpperCase(),
                      style: context.sqType.displayL.copyWith(height: 1, color: c.accent),
                    ),
                  const SizedBox(height: 18),
                  _ProgressionCard(
                    progression: pr,
                    deloadWeeks: _deloadWeeks(l, deload),
                    onToggle: (v) async {
                      await ref
                          .read(planRepositoryProvider)
                          .saveProgression(planId, pr.copyWith(enabled: v));
                      ref.invalidate(planDetailProvider(planId));
                    },
                    onEdit: () => showSqSheet<void>(
                      context,
                      title: l.planEditTitle,
                      child: _ProgressionSheet(planId: planId, initial: pr),
                    ),
                  ),
                  const SizedBox(height: 18),
                  SqSectionLabel(l.planTypicalWeek),
                  const SizedBox(height: 8),
                  for (final r in d.days) ...[
                    _DayRow(
                      letter: l.weekdayShort(r.weekday),
                      text: r.exerciseNames.take(2).join(' + '),
                    ),
                    const SizedBox(height: 8),
                  ],
                  const SizedBox(height: 10),
                  SqSectionLabel(l.planLoadPerWeek),
                  const SizedBox(height: 10),
                  _LoadBars(weeks: d.weeks, incrementKg: pr.enabled ? pr.incrementKg : 0),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(SqSpace.screen, 0, SqSpace.screen, 16),
              child: SqButton(key: const Key('plan-start'), label: l.planStart, onPressed: start),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressionCard extends StatelessWidget {
  const _ProgressionCard({
    required this.progression,
    required this.deloadWeeks,
    required this.onToggle,
    required this.onEdit,
  });

  final PlanProgression progression;
  final String deloadWeeks;
  final ValueChanged<bool> onToggle;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final p = progression;
    return Material(
      color: SqPalette.moss900,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        key: const Key('plan-progression'),
        borderRadius: BorderRadius.circular(16),
        onTap: onEdit,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: SqPalette.moss700),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SqIcon(SqIcons.progreso, color: c.accent),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.planAutoProgression,
                      style: context.sqType.kicker.copyWith(color: c.accent),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      p.enabled
                          ? l.planProgressionRule(fmtKg(p.incrementKg))
                          : l.planProgressionOff,
                      style: context.sqType.bodyM.copyWith(color: c.textPrimary),
                    ),
                    Text(
                      l.planDeloadRule(deloadWeeks, fmtKg(p.deloadPct)),
                      style: context.sqType.bodyM.copyWith(color: c.textSecondary, fontSize: 13),
                    ),
                  ],
                ),
              ),
              SqToggle(value: p.enabled, onChanged: onToggle, semanticLabel: l.planAutoProgression),
            ],
          ),
        ),
      ),
    );
  }
}

/// Editar la progresión del plan (conservadora por defecto, editable).
class _ProgressionSheet extends ConsumerStatefulWidget {
  const _ProgressionSheet({required this.planId, required this.initial});

  final String planId;
  final PlanProgression initial;

  @override
  ConsumerState<_ProgressionSheet> createState() => _ProgressionSheetState();
}

class _ProgressionSheetState extends ConsumerState<_ProgressionSheet> {
  late PlanProgression _p = widget.initial;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SqStepper(
          label: l.planIncrement,
          value: _p.incrementKg,
          step: 0.5,
          min: 0.5,
          max: 10,
          unit: 'kg',
          onChanged: (v) => setState(() => _p = _p.copyWith(incrementKg: v)),
        ),
        const SizedBox(height: 12),
        SqStepper(
          label: l.planDeloadPct,
          value: -_p.deloadPct,
          step: 5,
          max: 30,
          unit: '%',
          onChanged: (v) => setState(() => _p = _p.copyWith(deloadPct: -v)),
        ),
        const SizedBox(height: 10),
        Text(l.planEditHint, style: context.sqType.bodyM.copyWith(color: c.textMuted)),
        const SizedBox(height: 16),
        SqButton(
          label: l.save,
          onPressed: () async {
            await ref.read(planRepositoryProvider).saveProgression(widget.planId, _p);
            ref.invalidate(planDetailProvider(widget.planId));
            if (context.mounted) Navigator.pop(context);
          },
        ),
      ],
    );
  }
}

class _DayRow extends StatelessWidget {
  const _DayRow({
    required this.letter,
    required this.text,
    this.highlight = false,
    this.done = false,
    this.today,
    super.key,
  });

  final String letter;
  final String text;
  final bool highlight;
  final bool done;
  final String? today;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final fg = highlight ? c.textOnAccent : c.textPrimary;
    return AnimatedContainer(
      duration: SqMotion.tab,
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: highlight ? c.accent : c.bgElevated,
        borderRadius: BorderRadius.circular(12),
        border: highlight ? null : Border.all(color: c.borderSubtle),
      ),
      child: Row(
        children: [
          if (today == null && !done && !highlight)
            Container(
              width: 30,
              height: 30,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: c.accent, borderRadius: BorderRadius.circular(8)),
              child: Text(
                letter,
                style: context.sqType.title.copyWith(color: c.textOnAccent, fontSize: 16),
              ),
            )
          else
            SizedBox(
              width: 30,
              child: Text(
                letter,
                textAlign: TextAlign.center,
                style: context.sqType.displayM.copyWith(
                  fontSize: 22,
                  color: highlight ? c.textOnAccent : c.accent,
                ),
              ),
            ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.sqType.bodyM.copyWith(color: fg, fontWeight: FontWeight.w600),
            ),
          ),
          if (today != null) SqTag(today!, kind: SqTagKind.ink),
          if (done) SqIcon(SqIcons.check, color: c.accent),
        ],
      ),
    );
  }
}

/// Barras de carga relativa por semana (descarga más baja). La primera en Volt.
class _LoadBars extends StatelessWidget {
  const _LoadBars({required this.weeks, required this.incrementKg});

  final List<PlanWeek> weeks;
  final double incrementKg;
  static const current = 1;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    var level = 1.0;
    final values = <double>[];
    for (final w in weeks) {
      values.add(w.isDeload ? level * w.loadPct / 100 : level);
      if (!w.isDeload) level += incrementKg * 0.02;
    }
    final maxV = values.fold<double>(0, (a, b) => b > a ? b : a);
    final minV = values.fold<double>(maxV, (a, b) => b < a ? b : a) * 0.82;
    return SizedBox(
      height: 64,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        spacing: 16,
        children: [
          for (final (i, v) in values.indexed)
            Expanded(
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: maxV == minV ? 1 : (v - minV) / (maxV - minV)),
                duration: Duration(milliseconds: 400 + 50 * i),
                curve: Curves.easeOutCubic,
                builder: (_, t, _) => Container(
                  height: 34 + 30 * t,
                  decoration: BoxDecoration(
                    color: i + 1 == current ? c.accent : c.bgRaised,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// F11-03 · Plan activo.
class ActivePlanPage extends ConsumerWidget {
  const ActivePlanPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final async = ref.watch(activePlanProvider);
    final v = async.value;
    if (async.isLoading && v == null) return const Scaffold();
    if (v == null) {
      // Sin plan activo (terminado o abandonado): vuelve a la lista.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go(Routes.plans);
      });
      return const Scaffold();
    }
    final next = v.next;
    final lp = v.lastProgress;
    final (bannerTitle, bannerBody) = v.isDeload
        ? (l.planDeloadTitle, l.planDeloadBody)
        : lp == null
        ? (l.planFirstTitle, l.planFirstBody)
        : (lp['up'] as int) > 0
        ? (l.planBumpedTitle(fmtKg((lp['kg'] as num).toDouble())), l.planBumpedBody)
        : (l.planKeptTitle, l.planKeptBody);
    Future<void> startNext() async {
      if (next == null || next.routineId == null) return;
      unawaited(SqFeedback.cta());
      final id = await ref
          .read(workoutRepositoryProvider)
          .start(next.routineId, planSessionId: next.planSessionId);
      if (context.mounted) await context.push(Routes.workout(id));
      ref.invalidate(activePlanProvider);
    }

    Future<void> abandon() async {
      final repo = ref.read(planRepositoryProvider);
      final id = await repo.abandon();
      ref.invalidate(plansProvider);
      if (!context.mounted || id == null) return;
      showSqToast(
        context,
        l.planAbandoned,
        kind: SqToastKind.info,
        actionLabel: l.undo,
        onAction: () async {
          await repo.undoAbandon(id);
          ref
            ..invalidate(activePlanProvider)
            ..invalidate(plansProvider);
        },
      );
      context.go(Routes.plans);
    }

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(SqSpace.screen, 24, SqSpace.screen, 110),
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            v.plan.name.toUpperCase(),
                            style: context.sqType.kicker.copyWith(color: c.accent),
                          ),
                          const SizedBox(height: 10),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              l.planWeekOf(v.week, v.plan.weeks).toUpperCase(),
                              maxLines: 1,
                              style: context.sqType.displayL.copyWith(height: 1, fontSize: 40),
                            ),
                          ),
                          if (v.isDeload) ...[
                            const SizedBox(height: 8),
                            SqTag(l.planDeloadBadge, kind: SqTagKind.sky),
                          ],
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 24),
                      child: SqRing(
                        progress: v.progress,
                        size: 88,
                        child: Text(
                          '${(v.progress * 100).round()}%',
                          style: context.sqType.displayM.copyWith(fontSize: 20),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _WeekChips(week: v.week, total: v.plan.weeks),
                const SizedBox(height: 22),
                SqSectionLabel(l.planThisWeek),
                const SizedBox(height: 8),
                for (final r in v.rows) ...[
                  _DayRow(
                    key: Key('plan-day-${r.weekday}'),
                    letter: l.weekdayShort(r.weekday),
                    text:
                        '${r.mainName} ${r.mainSets}×${r.mainReps}'
                        '${r.mainKg == null ? '' : ' · ${fmtKg(r.mainKg!)} kg'}',
                    highlight: !r.done && r.weekday == v.todayWeekday,
                    done: r.done,
                    today: !r.done && r.weekday == v.todayWeekday ? l.todayTag : null,
                  ),
                  const SizedBox(height: 8),
                ],
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: SqPalette.moss900,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      SqIcon(SqIcons.progreso, color: c.accent),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              bannerTitle,
                              style: context.sqType.bodyM.copyWith(
                                color: c.textPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              bannerBody,
                              style: context.sqType.bodyM.copyWith(color: c.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    key: const Key('plan-abandon'),
                    onPressed: abandon,
                    child: Text(l.planAbandon, style: TextStyle(color: c.textMuted)),
                  ),
                ),
              ],
            ),
            Positioned(
              right: SqSpace.screen,
              bottom: 16,
              child: next == null
                  ? SqTag(l.planAllDone)
                  : SqButton(
                      key: const Key('plan-start-next'),
                      label: l.planStartDay(l.weekdayLong(next.weekday).toUpperCase()),
                      icon: SqIcons.mas,
                      expand: false,
                      onPressed: startNext,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeekChips extends StatelessWidget {
  const _WeekChips({required this.week, required this.total});

  final int week;
  final int total;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Row(
      spacing: 8,
      children: [
        for (var i = 1; i <= total; i++)
          Expanded(
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: i < week ? c.accent : (i == week ? SqPalette.moss900 : c.bgElevated),
                  borderRadius: BorderRadius.circular(8),
                  border: i == week ? Border.all(color: c.accent, width: 1.5) : null,
                ),
                child: Text(
                  'S$i',
                  style: context.sqType.displayM.copyWith(
                    fontSize: 14,
                    color: i < week ? c.textOnAccent : (i == week ? c.accent : c.textMuted),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
