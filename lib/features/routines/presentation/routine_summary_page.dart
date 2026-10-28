import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../library/presentation/exercise_sheet_widgets.dart';
import '../../workout/domain/progression.dart';
import '../../workout/presentation/start_workout.dart';
import '../data/routine_repository.dart';
import '../domain/routine_draft.dart';

/// Datos de F03-13: borrador + carga por músculo (series × % del músculo).
class RoutineSummaryData {
  const RoutineSummaryData({required this.draft, required this.load, required this.days});
  final RoutineDraft draft;

  /// músculo → carga relativa, ordenado de mayor a menor.
  final List<(String, double)> load;
  final Set<int> days;

  /// Volumen estimado en kg: series × reps × (peso fijado o última vez).
  double get volumeKg =>
      draft.items.fold(0, (a, i) => a + i.sets * i.reps * (i.weightKg ?? i.lastKg ?? 0));
}

final routineSummaryProvider = FutureProvider.autoDispose.family<RoutineSummaryData, String>((
  ref,
  id,
) async {
  final db = ref.watch(databaseProvider);
  final repo = ref.watch(routineRepositoryProvider);
  final draft = await repo.loadDraft(id);
  final load = <String, double>{};
  for (final it in draft.items) {
    for (final m in await db.exercisesDao.musclesFor(it.exerciseId)) {
      load[m.muscle] = (load[m.muscle] ?? 0) + it.sets * m.pct;
    }
  }
  final sorted = load.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
  return RoutineSummaryData(
    draft: draft,
    load: [for (final e in sorted) (e.key, e.value)],
    days: (await repo.daysUsing(id)).toSet(),
  );
});

/// F03-13: resumen al guardar una rutina nueva — días, duración, series,
/// volumen estimado, músculos y "Empezar ahora".
class RoutineSummaryPage extends ConsumerStatefulWidget {
  const RoutineSummaryPage({required this.routineId, super.key});
  final String routineId;

  @override
  ConsumerState<RoutineSummaryPage> createState() => _RoutineSummaryPageState();
}

class _RoutineSummaryPageState extends ConsumerState<RoutineSummaryPage> {
  Set<int>? _days;

  Future<void> _applyDays(RoutineSummaryData d) async {
    final repo = ref.read(routineRepositoryProvider);
    final days = _days ?? d.days;
    for (var w = 1; w <= 7; w++) {
      if (days.contains(w) && !d.days.contains(w)) {
        await repo.assignDay(w, routineId: widget.routineId);
      }
      if (!days.contains(w) && d.days.contains(w)) await repo.assignDay(w);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final async = ref.watch(routineSummaryProvider(widget.routineId));
    final d = async.value;
    return Scaffold(
      appBar: SqTopBar(title: l.summaryTitle, onBack: () => context.pop()),
      body: d == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              children: [
                Text(
                  d.draft.name.toUpperCase(),
                  style: context.sqType.displayXl.copyWith(fontSize: 46, height: 1),
                ),
                const SizedBox(height: 14),
                _DayChips(
                  days: _days ?? d.days,
                  onToggle: (w) {
                    SqFeedback.tap();
                    final s = {..._days ?? d.days};
                    s.contains(w) ? s.remove(w) : s.add(w);
                    setState(() => _days = s);
                  },
                ),
                const SizedBox(height: 18),
                Row(
                  spacing: 10,
                  children: [
                    _Stat(l.sumDuration, '~${d.draft.estimatedMinutes}', l.minUnit),
                    _Stat(l.sumSets, '${d.draft.totalSets}', null),
                    _Stat(l.volumeEst, fmtKg(d.volumeKg / 1000), l.tonUnit),
                  ],
                ),
                const SizedBox(height: 24),
                _Muscles(load: d.load),
                const SizedBox(height: 18),
                SqButton(
                  key: const Key('summary-start'),
                  label: l.startNow,
                  icon: SqIcons.reproducir,
                  variant: SqButtonVariant.secondary,
                  onPressed: d.draft.items.isEmpty
                      ? null
                      : () async {
                          await _applyDays(d);
                          if (context.mounted) await startWorkout(context, ref, widget.routineId);
                        },
                ),
              ],
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(SqSpace.screen, 8, SqSpace.screen, 12),
          child: SqButton(
            key: const Key('summary-save'),
            label: l.saveRoutineBig,
            onPressed: d == null
                ? null
                : () async {
                    await _applyDays(d);
                    unawaited(SqFeedback.cta());
                    if (context.mounted) context.pushReplacement(Routes.routine(widget.routineId));
                  },
          ),
        ),
      ),
    );
  }
}

class _DayChips extends StatelessWidget {
  const _DayChips({required this.days, required this.onToggle});
  final Set<int> days;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    return Row(
      spacing: 7,
      children: [
        for (var w = 1; w <= 7; w++)
          Expanded(
            child: SqPressable(
              key: Key('sum-day-$w'),
              onTap: () => onToggle(w),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: days.contains(w) ? c.accent : c.bgElevated,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: days.contains(w) ? c.accent : c.borderSubtle),
                ),
                child: Text(
                  l.weekdayShort(w),
                  style: context.sqType.title.copyWith(
                    fontSize: 17,
                    color: days.contains(w) ? c.textOnAccent : c.textPrimary,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value, this.unit);
  final String label;
  final String value;
  final String? unit;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Expanded(
      child: Container(
        height: 112,
        padding: const EdgeInsets.fromLTRB(14, 18, 8, 12),
        decoration: BoxDecoration(
          color: c.bgElevated,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: c.borderSubtle),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.clip,
              style: context.sqType.caps.copyWith(color: c.textSecondary),
            ),
            const Spacer(),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: value, style: context.sqType.displayXl.copyWith(fontSize: 44)),
                    if (unit != null)
                      TextSpan(
                        text: ' $unit',
                        style: context.sqType.bodyL.copyWith(color: c.textSecondary),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Muscles extends StatelessWidget {
  const _Muscles({required this.load});
  final List<(String, double)> load;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final top = load.take(4).toList();
    final maxV = top.isEmpty ? 1.0 : top.first.$2;
    // Los 2 primeros cuentan como principales (Volt), el resto secundarios.
    final roles = <ExerciseMuscle>[
      for (final (i, (m, v)) in load.indexed)
        ExerciseMuscle(
          exerciseId: '',
          muscle: m,
          role: i < 2 && v >= maxV * 0.5 ? 'primary' : 'secondary',
          pct: v.round(),
        ),
    ];
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: c.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.musclesWorked, style: context.sqType.caps.copyWith(color: c.textSecondary)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(flex: 16, child: BodyMapPair(muscles: roles)),
              const SizedBox(width: 12),
              Expanded(
                flex: 10,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (i, (m, v)) in top.indexed)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(l.muscle(m), style: context.sqType.bodyM),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(SqRadius.pill),
                              child: TweenAnimationBuilder<double>(
                                tween: Tween(begin: 0, end: math.max(v / maxV, 0.04)),
                                duration: Duration(milliseconds: 500 + i * 120),
                                curve: Curves.easeOutCubic,
                                builder: (_, x, _) => LinearProgressIndicator(
                                  value: x,
                                  minHeight: 5,
                                  backgroundColor: c.bgRaised,
                                  color: i < 2 && v >= maxV * 0.5
                                      ? c.accent
                                      : const Color(0xFF4FB884),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
