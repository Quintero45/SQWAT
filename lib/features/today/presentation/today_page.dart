import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../help/presentation/help_sheet.dart';
import '../../injuries/data/injury_repository.dart';
import '../../injuries/presentation/injury_widgets.dart';
import '../../onboarding/data/profile_repository.dart';
import '../../plans/data/plan_repository.dart';
import '../../plans/presentation/plan_labels.dart';
import '../../plans/presentation/plan_widgets.dart';
import '../../recovery/data/recovery_repository.dart';
import '../../recovery/domain/recovery.dart';
import '../../recovery/presentation/sleep_sheet.dart';
import '../../routines/data/routine_repository.dart';
import '../../stats/data/muscle_volume.dart';
import '../../stats/data/stats_repository.dart';
import '../../stats/presentation/muscle_sets_page.dart';
import '../../workout/data/workout_repository.dart';
import '../../workout/domain/progression.dart';
import '../../workout/presentation/start_workout.dart';

/// Pestaña Hoy (Figma "04 Inicio" F02-01 y "11 Día de descanso" F02-02).
///
/// Aprenderás: la pantalla combina varios streams (perfil, plan semanal, sesión
/// activa, estadísticas). Cada uno se "observa" con ref.watch y la UI se repinta
/// sola cuando cambia la base de datos.
class TodayPage extends ConsumerWidget {
  const TodayPage({super.key});

  static DateTime Function() clock = DateTime.now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final now = clock();
    final name = ref.watch(profileProvider).value?.name;
    final plan = ref.watch(weekPlanProvider).value ?? const [];
    final summaries = ref.watch(routineSummariesProvider).value ?? const [];
    final active = ref.watch(activeSessionProvider).value;
    final stats = ref.watch(statsProvider).value;

    final today = plan.where((d) => d.weekday == now.weekday).firstOrNull;
    final isRest = today?.isRest ?? false;
    final planned =
        summaries.where((s) => s.routine.id == today?.routineId).firstOrNull ??
        (today == null && summaries.isNotEmpty ? summaries.first : null);
    final date = fmtTodayDate(now);
    final noActivePlan = switch (ref.watch(activePlanProvider)) {
      AsyncData(value: null) => true,
      _ => false,
    };

    if (isRest && active == null) return _RestDay(date: date);

    final title = planned?.routine.name.toUpperCase() ?? l.todayFree;
    return Scaffold(
      backgroundColor: c.bgBase,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(SqSpace.screen, 16, SqSpace.screen, 24),
          children: [
            for (final (i, w) in [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      name == null ? l.hello : l.helloName(name),
                      style: context.sqType.bodyM.copyWith(
                        color: c.textSecondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SqIconButton(
                    icon: SqIcons.notificacion,
                    size: 44,
                    tooltip: l.reminders,
                    onPressed: () => context.go(Routes.profile),
                  ),
                ],
              ),
              Text(date, style: context.sqType.kicker.copyWith(color: c.accent)),
              Text(
                planned == null ? l.todayFree : l.todayDay(title),
                style: context.sqType.displayXl.copyWith(fontSize: 52, height: 0.95),
              ),
              const SizedBox(height: 14),
              // F23-02: sin plan y sin rutina para hoy, «Armemos tu plan» va primero.
              if (planned == null && noActivePlan) ...[
                const _BuildPlanCard(key: Key('today-build-plan')),
                const SizedBox(height: 20),
              ],
              SqPressable(
                onTap: () => context.push(Routes.streak),
                child: SqStreakCard(
                  days: stats?.streak ?? 0,
                  trainedWeekdays: stats?.trainedThisWeek ?? const {},
                  title: l.streakTitle(stats?.streak ?? 0),
                  subtitle: l.streakSub,
                  weekdayLetters: const ['L', 'M', 'X', 'J', 'V', 'S', 'D'],
                ),
              ),
              const SizedBox(height: 20),
              _TodayCard(
                title: active != null ? l.inProgress : title,
                meta: planned == null
                    ? l.todayFreeBody
                    : l.todayMeta(
                        planned.exerciseCount,
                        (planned.totalSets * 130 / 60).round(),
                        planned.totalSets,
                      ),
                cta: active != null ? l.continueWorkout : l.startSet,
                onStart: () => active != null
                    ? context.push(Routes.workout(active.id))
                    : planned == null
                    ? context.go(Routes.workouts)
                    : startWorkout(context, ref, planned.routine.id),
              ),
              const SizedBox(height: 16),
              const TodayMuscleCard(),
              if (ref.watch(muscleWeekProvider(0)).value?.total case final n? when n > 0)
                const SizedBox(height: 16),
              Row(
                spacing: 16,
                children: [
                  Expanded(
                    child: SqStatCard(
                      label: l.weekVolume,
                      info: const HelpButton(HelpTopic.kilos),
                      value: _tons(stats?.weekVolumeKg ?? 0),
                      numeric: (stats?.weekVolumeKg ?? 0) / 1000,
                      unit: 't',
                      trend: _trend(stats?.weekVolumeKg, stats?.prevWeekVolumeKg),
                    ),
                  ),
                  Expanded(
                    child: SqStatCard(
                      accent: true,
                      label: stats?.lastPr == null ? l.prLabel : l.prOf(stats!.lastPr!.name),
                      value: stats?.lastPr == null ? '—' : fmtKg(stats!.lastPr!.kg),
                      numeric: stats?.lastPr?.kg,
                      unit: stats?.lastPr == null ? '' : 'kg',
                      trend: stats?.lastPr?.delta == null
                          ? null
                          : '+${fmtKg(stats!.lastPr!.delta!)} kg',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (planned != null && noActivePlan) ...[
                const _BuildPlanCard(key: Key('today-build-plan')),
                const SizedBox(height: 16),
              ],
              SqEntryTile(
                key: const Key('today-tools'),
                icon: SqIcons.temporizador,
                title: l.toolsTitle,
                hint: l.toolsKicker,
                onTap: () => context.go(Routes.tools),
              ),
              const SizedBox(height: 28),
              Text(
                l.footerTagline,
                textAlign: TextAlign.center,
                style: context.sqType.bodyM.copyWith(color: c.textMuted, fontSize: 13),
              ),
            ].indexed)
              SqStagger(index: i, child: w),
          ],
        ),
      ),
    );
  }

  static String _tons(double kg) => fmtKg(kg / 1000);

  static String? _trend(double? now, double? prev) {
    if (now == null || prev == null || prev == 0) return null;
    final p = ((now - prev) / prev * 100).round();
    return '${p >= 0 ? '+' : ''}$p%';
  }
}

/// Tarjeta "entreno de hoy" (190 alto): panel moss diagonal + marca + HOY.
class _TodayCard extends StatelessWidget {
  const _TodayCard({
    required this.title,
    required this.meta,
    required this.cta,
    required this.onStart,
  });
  final String title;
  final String meta;
  final String cta;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    return Container(
      height: 190,
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c.borderSubtle),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: SqDiagonalPanel(
                  color: c.bgBrand,
                  topInset: 116,
                  bottomInset: 166,
                  corner: 20,
                ),
              ),
            ),
            Positioned(
              right: 14,
              top: 50,
              child: SqMark(width: 90, color: c.isLight ? SqPalette.moss500 : SqPalette.moss700),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SqTag(l.todayTag),
                  const SizedBox(height: 14),
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.sqType.displayM.copyWith(fontSize: 36, height: 1),
                  ),
                  Text(
                    meta,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.sqType.bodyM.copyWith(color: c.textSecondary, fontSize: 13),
                  ),
                  const Spacer(),
                  SqButton(label: cta, icon: SqIcons.reproducir, onPressed: onStart),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// F02-02: día de descanso.
class _RestDay extends ConsumerWidget {
  const _RestDay({required this.date});
  final String date;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rec = ref.watch(recoveryProvider).value;
    final sleep = rec?.sleep;
    final mins = sleep == null ? null : (sleep.hours * 60).round();
    final c = context.sq;
    final l = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: c.bgBase,
      body: Stack(
        children: [
          SqPolygon(
            points: const [Offset(0, 120), Offset(390, 80), Offset(390, 420), Offset(0, 460)],
            color: c.bgBrand,
          ),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(SqSpace.screen, 16, SqSpace.screen, 24),
              children: [
                Text(date, style: context.sqType.kicker.copyWith(color: c.textSecondary)),
                const SizedBox(height: 60),
                Text(
                  l.restDayKicker,
                  style: context.sqType.displayM.copyWith(fontSize: 20, color: c.accent),
                ),
                Text(
                  l.restDayTitle,
                  style: context.sqType.displayXl.copyWith(fontSize: 72, height: 0.95),
                ),
                Text(l.restDayBody, style: context.sqType.bodyM.copyWith(color: c.textSecondary)),
                const SizedBox(height: 24),
                const Center(child: SqArtwork(SqArt.restDay, height: 150)),
                const SizedBox(height: 24),
                Text(
                  l.restRecoveryPlan,
                  style: context.sqType.caps.copyWith(color: c.textSecondary),
                ),
                const SizedBox(height: 12),
                SqEntryTile(
                  key: const Key('rest-sleep'),
                  icon: SqIcons.luna,
                  title: l.restSleepRow,
                  hint: mins == null
                      ? l.restSleepEmpty
                      : l.recoverySleepValue(mins ~/ 60, mins % 60),
                  onTap: () => showSleepSheet(
                    context,
                    rec?.defaults ?? SleepDefaults.fallback,
                    current: sleep,
                  ),
                ),
                const SizedBox(height: 12),
                SqButton(
                  key: const Key('rest-recovery'),
                  label: l.restSeeRecovery,
                  size: SqButtonSize.m,
                  onPressed: () => context.go(Routes.recovery),
                ),
                const SizedBox(height: 8),
                SqButton(
                  label: l.trainAnyway,
                  variant: SqButtonVariant.ghost,
                  size: SqButtonSize.m,
                  onPressed: () => context.go(Routes.workouts),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

const _days = ['LUNES', 'MARTES', 'MIÉRCOLES', 'JUEVES', 'VIERNES', 'SÁBADO', 'DOMINGO'];
const _months = [
  'ENE',
  'FEB',
  'MAR',
  'ABR',
  'MAY',
  'JUN',
  'JUL',
  'AGO',
  'SEP',
  'OCT',
  'NOV',
  'DIC',
];

/// "MARTES 27 OCT" (sin depender de datos de locale).
String fmtTodayDate(DateTime d) => '${_days[d.weekday - 1]} ${d.day} ${_months[d.month - 1]}';

/// F23-02 · «Armemos tu plan»: resumen de tu perfil (objetivo, nivel, días, equipo, molestias).
class _BuildPlanCard extends ConsumerWidget {
  const _BuildPlanCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final p = ref.watch(profileProvider).value;
    final marks = ref.watch(injuriesProvider).value ?? const [];
    return PlanTodayCard(
      tag: l.planTodayTag,
      title: l.planTodayTitle,
      body: l.planTodayBody,
      chips: [
        if (p != null) ...[
          goalLabel(l, p.goal),
          levelLabel(l, p.level),
          l.planDaysCount(p.daysPerWeek),
          equipmentLabel(l, p.equipmentProfile),
        ],
      ],
      emberChip: marks.isEmpty
          ? null
          : l.planTodayCaring(l.zoneName(marks.first.zone).toLowerCase()),
      ctaLabel: l.planBuildCta,
      onTap: () => context.push(Routes.buildPlan),
    );
  }
}
