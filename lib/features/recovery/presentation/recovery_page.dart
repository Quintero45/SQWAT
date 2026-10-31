import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/sq_body.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../help/presentation/help_sheet.dart';
import '../../routines/data/routine_repository.dart';
import '../../today/presentation/today_page.dart';
import '../../workout/presentation/start_workout.dart';
import '../data/recovery_repository.dart';
import '../domain/recovery.dart';
import 'sleep_sheet.dart';

/// F15-01 / F15-03 / F15-04 · Hub de recuperación (Progreso → Recuperación).
///
/// Aprenderás: una pantalla que RESUME varios datos (series, sueño, energía y
/// carga) en una sola decisión: "qué entrenar hoy". Todo es orientativo.
class RecoveryPage extends ConsumerWidget {
  const RecoveryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final d = ref.watch(recoveryProvider).value;
    final now = ref.watch(recoveryRepositoryProvider).now();
    final children = <Widget>[
      SqPageHeader(
        kicker: fmtTodayDate(now),
        title: l.recoveryTitle,
        trailing: const HelpButton(HelpTopic.recovery),
      ),
      const SizedBox(height: 2),
      if (d == null)
        const SizedBox(height: 250)
      else ...[
        _MapCard(states: d.empty ? null : d.states, missing: Recovery.minSessions - d.sessions),
        const SizedBox(height: 14),
        AnimatedSwitcher(
          duration: SqMotion.tab,
          child: d.empty
              ? const _StarterCard(key: Key('rec-starter'))
              : d.showDeload
              ? _DeloadCard(key: const Key('rec-deload'), weeks: d.load.deloadWeeks)
              : _SuggestCard(key: const Key('rec-suggest'), s: d.suggestion),
        ),
        const SizedBox(height: 22),
        _SleepRow(data: d),
        const SizedBox(height: 18),
        if (d.empty)
          Text(
            l.recoverySleepHint,
            style: context.sqType.bodyM.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: c.textMuted,
            ),
          )
        else ...[
          _EnergyRow(level: d.energy),
          const SizedBox(height: 22),
          _WeeklyLoad(load: d.load),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              SqIcon(SqIcons.info, size: 16, color: c.textMuted),
              Expanded(
                child: Text(
                  l.recoveryNotice,
                  key: const Key('rec-notice'),
                  style: context.sqType.bodyM.copyWith(fontSize: 13, color: c.textMuted),
                ),
              ),
            ],
          ),
        ],
      ],
    ];
    return Scaffold(
      backgroundColor: c.bgBase,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(SqSpace.screen, 50, SqSpace.screen, 24),
          children: [for (final (i, w) in children.indexed) SqStagger(index: i, child: w)],
        ),
      ),
    );
  }
}

String sleepQualityLabel(AppLocalizations l, int q) =>
    [l.sleepQ1, l.sleepQ2, l.sleepQ3, l.sleepQ4][q - 1];

/// Colores del mapa de recuperación (Figma F21-05).
abstract final class RecoveryColors {
  static const ready = '#C6FF3D';
  static const recovering = '#4FB884';
  static const fatigued = '#FF6B3D';

  static String? of(MuscleState? s) => switch (s) {
    MuscleState.ready => ready,
    MuscleState.recovering => recovering,
    MuscleState.fatigued => fatigued,
    null => null,
  };
}

/// Muñeco de frente o espalda (F21-05) con cada músculo coloreado por su estado.
/// El antebrazo no tiene estado propio: sigue al bíceps (frente) o al tríceps (espalda).
class RecoveryBody extends StatelessWidget {
  const RecoveryBody({required this.front, required this.width, super.key, this.states});
  final bool front;
  final double width;

  /// null = vacío (todo apagado, F21-06).
  final Map<String, MuscleState>? states;

  static Map<String, String> fillsOf(Map<String, MuscleState> states) => {
    for (final e in states.entries) e.key: ?RecoveryColors.of(e.value),
  };

  @override
  Widget build(BuildContext context) {
    final st = states;
    final arm = st == null ? null : RecoveryColors.of(st[front ? 'biceps' : 'triceps']);
    return AnimatedSwitcher(
      duration: SqMotion.tab,
      child: SqBody(
        key: ValueKey(Object.hash(front, st?.toString())),
        front: front,
        width: width,
        style: st == null ? SqBodyStyle.zones : SqBodyStyle.dark,
        fills: st == null ? const {} : fillsOf(st),
        extra: {'antebrazo': ?arm},
      ),
    );
  }
}

Color _hex(String h) => Color(int.parse('FF${h.substring(1)}', radix: 16));

/// Tarjeta del mapa (F21-05): 290 de alto, muñecos de 120 y leyenda abajo.
/// Vacío (F21-06): muñecos apagados y aviso "ENTRENA N VECES" encima.
class _MapCard extends StatelessWidget {
  const _MapCard({required this.states, required this.missing});
  final Map<String, MuscleState>? states;
  final int missing;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    Widget dot(String hex, String t) => SizedBox(
      width: 100,
      child: Row(
        spacing: 6,
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: _hex(hex), borderRadius: BorderRadius.circular(4)),
          ),
          Text(
            t,
            style: context.sqType.bodyM.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: c.textSecondary,
            ),
          ),
        ],
      ),
    );
    return Container(
      key: const Key('rec-map'),
      height: 290,
      decoration: BoxDecoration(
        color: c.bgSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: c.borderSubtle),
      ),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: 8,
            child: Row(
              spacing: 82,
              children: [
                RecoveryBody(front: true, width: 120, states: states),
                RecoveryBody(front: false, width: 120, states: states),
              ],
            ),
          ),
          if (states == null)
            Positioned(
              top: 92,
              child: Container(
                key: const Key('rec-empty'),
                width: 270,
                height: 84,
                decoration: BoxDecoration(
                  color: const Color(0xFF121D17),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: c.borderSubtle),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      l.recoveryEmptyTitle(missing),
                      style: context.sqType.displayM.copyWith(
                        fontSize: 24,
                        color: c.accent,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l.recoveryEmptyBody2,
                      textAlign: TextAlign.center,
                      style: context.sqType.bodyM.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                        color: c.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Positioned(
            top: 274,
            child: Row(
              children: [
                dot(RecoveryColors.ready, l.recoveryReady),
                dot(RecoveryColors.recovering, l.recLegendMid),
                SizedBox(width: 84, child: dot(RecoveryColors.fatigued, l.recLegendTired)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

TextStyle _label(BuildContext context) => context.sqType.caps.copyWith(
  fontSize: 11,
  letterSpacing: 1.5,
  fontWeight: FontWeight.w800,
  color: context.sq.textSecondary,
);

/// ¿CÓMO DORMISTE? en 1 toque (F21-05): 4 opciones de 44 con las horas habituales.
/// Las horas exactas se ajustan desde el enlace de la derecha.
class _SleepRow extends ConsumerWidget {
  const _SleepRow({required this.data});
  final RecoveryData data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final s = data.sleep;
    final mins = s == null ? null : (s.hours * 60).round();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text(l.recoverySleepAsk, style: _label(context))),
            Semantics(
              button: true,
              child: GestureDetector(
                key: const Key('rec-sleep'),
                behavior: HitTestBehavior.opaque,
                onTap: () => showSleepSheet(context, data.defaults, current: s),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    spacing: 2,
                    children: [
                      Text(
                        mins == null
                            ? l.recoverySleepSetHours
                            : mins % 60 == 0
                            ? l.recoverySleepHours(mins ~/ 60)
                            : l.recoverySleepValue(mins ~/ 60, mins % 60),
                        style: context.sqType.bodyM.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: c.textSecondary,
                        ),
                      ),
                      SqIcon(SqIcons.chevron, size: 14, color: c.textMuted),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          spacing: 6,
          children: [
            for (var i = 1; i <= 4; i++)
              Expanded(
                child: QualityTile(
                  key: Key('rec-q$i'),
                  label: sleepQualityLabel(l, i),
                  selected: s?.quality == i,
                  height: 44,
                  onTap: () async {
                    final def = data.defaults;
                    await ref
                        .read(recoveryRepositoryProvider)
                        .logSleep(
                          quality: i,
                          bed: s?.bedTime ?? def.bed,
                          wake: s?.wakeTime ?? def.wake,
                        );
                    unawaited(SqFeedback.setDone());
                  },
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// ENERGÍA en 1 toque (F21-05): 5 segmentos de 16 a la derecha de la etiqueta.
class _EnergyRow extends ConsumerWidget {
  const _EnergyRow({required this.level});
  final int? level;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    return Row(
      children: [
        SizedBox(width: 86, child: Text(l.recoveryEnergy, style: _label(context))),
        for (var i = 1; i <= 5; i++)
          Expanded(
            child: Semantics(
              button: true,
              selected: level == i,
              label: l.energyLevel(i),
              child: GestureDetector(
                key: Key('rec-energy-$i'),
                behavior: HitTestBehavior.opaque,
                onTap: () async {
                  unawaited(SqFeedback.tap());
                  await ref.read(recoveryRepositoryProvider).logEnergy(i);
                  if (context.mounted) showSqToast(context, l.energySaved(i));
                },
                child: Padding(
                  padding: EdgeInsets.fromLTRB(i == 1 ? 0 : 3, 14, i == 5 ? 0 : 3, 14),
                  child: AnimatedContainer(
                    duration: SqMotion.tab,
                    curve: Curves.easeOutBack,
                    height: 16,
                    decoration: BoxDecoration(
                      color: (level ?? 0) >= i ? c.accent : const Color(0xFF1A2920),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Bloque de sugerencia (F21-05 Volt / F21-06 oscuro) con botón de 60.
class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.title,
    required this.body,
    required this.volt,
    this.onTap,
    this.playLabel,
    this.titleSize = 40,
  });
  final String title;
  final String body;
  final bool volt;
  final VoidCallback? onTap;
  final String? playLabel;
  final double titleSize;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final ink = c.textOnAccent;
    final fg = volt ? ink : c.textPrimary;
    final sub = volt ? ink : c.textSecondary;
    final card = Container(
      height: 120,
      decoration: BoxDecoration(
        color: volt ? c.accent : const Color(0xFF121D17),
        borderRadius: BorderRadius.circular(24),
        border: volt ? null : Border.all(color: c.borderSubtle),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 20,
            top: 19,
            right: onTap == null ? 20 : 92,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.recoverySuggestKicker,
                  style: _label(context).copyWith(letterSpacing: 2, color: sub),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    title.toUpperCase(),
                    maxLines: 1,
                    style: context.sqType.displayL.copyWith(
                      fontSize: titleSize,
                      color: fg,
                      height: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    body,
                    maxLines: 1,
                    softWrap: false,
                    style: context.sqType.bodyM.copyWith(
                      fontSize: 12,
                      fontWeight: volt ? FontWeight.w700 : FontWeight.w600,
                      color: sub,
                      height: 1.1,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null)
            Positioned(
              right: 16,
              top: 30,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: volt ? c.bgBase : c.accent,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: SqIcon(
                  SqIcons.reproducir,
                  color: volt ? c.accent : ink,
                  semanticLabel: playLabel,
                ),
              ),
            ),
        ],
      ),
    );
    if (onTap == null) return card;
    return SqPressable(
      onTap: () {
        unawaited(SqFeedback.cta());
        onTap!();
      },
      child: card,
    );
  }
}

class _SuggestCard extends ConsumerWidget {
  const _SuggestCard({required this.s, super.key});
  final RoutineSuggestion? s;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final s = this.s;
    String body() {
      if (s == null) return l.recoveryRestBody;
      final names = [for (final m in s.ready.take(3)) l.muscle(m)];
      if (names.isEmpty) return l.recoveryRestBody;
      for (var i = 1; i < names.length; i++) {
        names[i] = names[i].toLowerCase();
      }
      final joined = names.length == 1
          ? names.first
          : '${names.sublist(0, names.length - 1).join(', ')}${l.recoveryAnd}${names.last}';
      return names.length == 1 ? l.recoveryReadyOne(joined) : l.recoveryReadyMany(joined);
    }

    return _PlanCard(
      title: s?.routine.name ?? l.recoveryRestTitle,
      body: body(),
      volt: true,
      playLabel: s == null ? null : l.recoveryStart(s.routine.name),
      onTap: s == null ? null : () => unawaited(startWorkout(context, ref, s.routine.id)),
    );
  }
}

/// Sin historial (F21-06): "CUERPO COMPLETO · Sugerencia para empezar". Abre la
/// primera rutina si hay; si no, la lista de entrenos para elegir una plantilla.
class _StarterCard extends ConsumerWidget {
  const _StarterCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final first = ref.watch(routinesProvider).value?.firstOrNull?.id;
    return _PlanCard(
      title: l.recoveryStarterTitle,
      body: l.recoveryStarterBody,
      volt: false,
      titleSize: 34,
      playLabel: l.recoveryStart(l.recoveryStarterTitle),
      onTap: () => first == null
          ? context.go(Routes.workouts)
          : unawaited(startWorkout(context, ref, first)),
    );
  }
}

class _DeloadCard extends ConsumerWidget {
  const _DeloadCard({required this.weeks, super.key});
  final int weeks;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final ink = c.textOnAccent;
    return Container(
      height: 130,
      decoration: BoxDecoration(color: c.ember, borderRadius: BorderRadius.circular(20)),
      child: Stack(
        children: [
          Positioned(
            left: 24,
            top: 24,
            child: Row(
              spacing: 12,
              children: [
                SqIcon(SqIcons.alerta, size: 22, color: ink),
                Text(
                  l.recoveryDeloadTitle,
                  style: context.sqType.caps.copyWith(color: ink, fontSize: 15, letterSpacing: 1.2),
                ),
              ],
            ),
          ),
          Positioned(
            left: 24,
            top: 66,
            child: Text(
              l.recoveryDeloadBody(weeks, WeeklyLoad.deloadPct),
              softWrap: false,
              style: context.sqType.bodyM.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: ink,
                height: 1.6,
              ),
            ),
          ),
          Positioned(
            right: 16,
            top: 60,
            child: SqPressable(
              key: const Key('rec-apply'),
              onTap: () async {
                final repo = ref.read(recoveryRepositoryProvider);
                final prev = await repo.applyDeload();
                unawaited(SqFeedback.setDone());
                if (!context.mounted) return;
                showSqToast(
                  context,
                  l.recoveryDeloadApplied(WeeklyLoad.deloadPct),
                  actionLabel: l.undo,
                  onAction: () => repo.undoDeload(prev),
                );
              },
              child: Container(
                width: 114,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: c.bgRaised,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: c.borderStrong, width: 2),
                ),
                child: Text(
                  l.recoveryApply,
                  style: context.sqType.displayM.copyWith(fontSize: 20, color: c.textPrimary),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WeeklyLoad extends StatelessWidget {
  const _WeeklyLoad({required this.load});
  final WeeklyLoad load;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final level = load.level;
    final (label, color) = switch (level) {
      LoadLevel.high => (l.recoveryLoadHigh, c.ember),
      LoadLevel.low => (l.recoveryLoadLow, c.sky),
      LoadLevel.normal => (l.recoveryLoadNormal, c.accent),
    };
    final bars = load.bars;
    final weeks = load.isoWeeks.sublist(load.isoWeeks.length - bars.length);
    return SizedBox(
      height: 66,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 6,
            child: Text(
              l.recoveryWeekly,
              style: context.sqType.caps.copyWith(color: c.textSecondary),
            ),
          ),
          Positioned(
            left: 0,
            top: 34,
            child: Text(
              label,
              key: const Key('rec-level'),
              style: context.sqType.displayM.copyWith(fontSize: 16, color: color),
            ),
          ),
          Positioned(
            right: 4,
            top: 0,
            child: Row(
              spacing: 12,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final (i, v) in bars.indexed)
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 38,
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0, end: v),
                            duration: context.reduceMotion
                                ? Duration.zero
                                : const Duration(milliseconds: 600),
                            curve: Curves.easeOutCubic,
                            builder: (_, t, _) => Container(
                              width: 44,
                              height: (22 + 16 * t).clamp(22, 38),
                              decoration: BoxDecoration(
                                color: i == bars.length - 1 ? color : c.bgRaised,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        l.recoveryWeekLabel(weeks[i]),
                        style: context.sqType.caps.copyWith(fontSize: 11, color: c.textMuted),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
