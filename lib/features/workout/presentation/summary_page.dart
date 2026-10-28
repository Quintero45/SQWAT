import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../achievements/presentation/unlock_modal.dart';
import '../../stats/data/stats_repository.dart';
import '../data/workout_repository.dart';
import '../domain/progression.dart';
import 'workout_widgets.dart';

final _summaryProvider = FutureProvider.autoDispose.family<SessionSummary, String>(
  (ref, id) => ref.watch(workoutRepositoryProvider).summary(id),
);

/// Resumen de sesión (Figma F04-02 sin récord / F17-07 con récord).
class SummaryPage extends ConsumerStatefulWidget {
  const SummaryPage({required this.sessionId, super.key});

  final String sessionId;

  @override
  ConsumerState<SummaryPage> createState() => _SummaryPageState();
}

class _SummaryPageState extends ConsumerState<SummaryPage> {
  String get sessionId => widget.sessionId;

  Timer? _celebrate;

  @override
  void initState() {
    super.initState();
    // Los logros nuevos se celebran sobre el resumen (F08-03), tras su animación.
    _celebrate = Timer(const Duration(milliseconds: 900), () {
      if (mounted) celebrateAchievements(context, ref);
    });
  }

  @override
  void dispose() {
    _celebrate?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final sum = ref.watch(_summaryProvider(sessionId)).value;
    final stats = ref.watch(statsProvider).value;
    if (sum == null) {
      return Scaffold(backgroundColor: c.bgBase, body: const SizedBox.shrink());
    }
    final pr = sum.prs.isEmpty ? null : sum.prs.first;
    final minutes = sum.duration.inMinutes;
    final week = stats?.trainedThisWeek ?? const <int>{};
    return Scaffold(
      backgroundColor: c.bgBase,
      body: Stack(
        children: [
          // Polígono Volt de Figma "07 Sesión completa" (0,0 390,0 390,360 0,430).
          SqPolygon(
            points: const [Offset.zero, Offset(390, 0), Offset(390, 360), Offset(0, 430)],
            color: c.accent,
          ),
          Positioned(
            top: 90,
            right: 30,
            child: SafeArea(child: SqMark(width: 110, color: c.bgBase)),
          ),
          if (pr != null) const Positioned.fill(child: SqConfetti()),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(SqSpace.screen, 24, SqSpace.screen, 24),
              children: [
                ..._stagger([
                  Text(
                    l.sessionDoneKicker(minutes),
                    style: context.sqType.kicker.copyWith(color: c.textOnAccent),
                  ),
                  const SizedBox(height: 6),
                  // Una palabra por línea como en Figma: se encoge antes que partirse
                  // (en 360 dp "COMPLETA" partía y pisaba la W).
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      (pr == null ? l.sessionDoneTitle : l.newPrTitle).replaceAll('|', '\n'),
                      softWrap: false,
                      style: context.sqType.displayXl.copyWith(
                        fontSize: 60,
                        height: 0.92,
                        color: c.textOnAccent,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    sum.routineName ?? '',
                    style: context.sqType.bodyL.copyWith(color: c.textOnAccent),
                  ),
                  const SizedBox(height: 40),
                  if (pr != null) ...[
                    SqCard(
                      color: c.bgSurface,
                      borderColor: c.accent,
                      child: Row(
                        children: [
                          SqIcon(SqIcons.trofeo, size: 40, color: c.accent),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l.prCardKicker(pr.exerciseName.toUpperCase()),
                                  style: context.sqType.kicker.copyWith(color: c.accent),
                                ),
                                Text(
                                  '${fmtKg(pr.kg)} KG × ${pr.reps}',
                                  style: context.sqType.displayM,
                                ),
                                Text(
                                  pr.previousE1rm == null
                                      ? l.prE1rm(fmtKg(pr.e1rm))
                                      : '${l.prE1rm(fmtKg(pr.e1rm))} · +${fmtKg(pr.e1rm - pr.previousE1rm!)} kg',
                                  style: context.sqType.bodyM.copyWith(color: c.textSecondary),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  Row(
                    spacing: 10,
                    children: [
                      Expanded(
                        child: SqStatCard(
                          label: l.durationLabel,
                          value: '$minutes',
                          numeric: minutes.toDouble(),
                          unit: 'min',
                        ),
                      ),
                      Expanded(
                        child: SqStatCard(
                          label: l.volumeLabel,
                          value: fmtKg(sum.volumeKg),
                          numeric: sum.volumeKg,
                          unit: 'kg',
                        ),
                      ),
                      Expanded(
                        child: SqStatCard(
                          label: l.setsLabel,
                          value: '${sum.sets}',
                          numeric: sum.sets.toDouble(),
                          accent: true,
                        ),
                      ),
                    ],
                  ),
                  if (sum.prs.length > 1) ...[
                    const SizedBox(height: 16),
                    SqSectionLabel(l.otherPrs),
                    for (final p in sum.prs.skip(1))
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          '${p.exerciseName} · ${fmtKg(p.kg)} × ${p.reps}',
                          style: context.sqType.bodyL,
                        ),
                      ),
                  ],
                  const SizedBox(height: 20),
                  SqCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SqIcon(SqIcons.racha, color: c.accent),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                l.streakLine(stats?.streak ?? 1),
                                style: context.sqType.bodyL.copyWith(fontWeight: FontWeight.w800),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            for (var d = 1; d <= 7; d++)
                              _Day(letter: 'LMXJVSD'[d - 1], on: week.contains(d)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    spacing: 10,
                    children: [
                      Expanded(
                        child: SqButton(
                          label: l.share,
                          icon: SqIcons.compartir,
                          variant: SqButtonVariant.secondary,
                          // Compartir llega en una fase posterior: aviso en vez de un toque muerto.
                          onPressed: () => context.push(Routes.shareWorkout(sessionId)),
                        ),
                      ),
                      Expanded(
                        child: SqButton(label: l.done, onPressed: () => context.go(Routes.today)),
                      ),
                    ],
                  ),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

List<Widget> _stagger(List<Widget> items) => [
  for (final (i, w) in items.indexed) SqStagger(index: i, child: w),
];

class _Day extends StatelessWidget {
  const _Day({required this.letter, required this.on});
  final String letter;
  final bool on;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Container(
      width: 38,
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: on ? c.accent : c.bgRaised,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        letter,
        style: context.sqType.title.copyWith(
          fontSize: 18,
          color: on ? c.textOnAccent : c.textMuted,
        ),
      ),
    );
  }
}
