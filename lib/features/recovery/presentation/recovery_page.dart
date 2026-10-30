import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../help/presentation/help_sheet.dart';
import '../../library/presentation/exercise_sheet_widgets.dart';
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
      else if (d.empty)
        ..._empty(context, ref, d)
      else ...[
        _MapCard(states: d.states),
        const SizedBox(height: 18),
        Text(l.recoveryCheckin, style: context.sqType.caps.copyWith(color: c.textSecondary)),
        const SizedBox(height: 12),
        Row(
          spacing: 8,
          children: [
            Expanded(child: _SleepCard(data: d)),
            Expanded(child: _EnergyCard(level: d.energy)),
          ],
        ),
        const SizedBox(height: 16),
        AnimatedSwitcher(
          duration: SqMotion.tab,
          child: d.showDeload
              ? _DeloadCard(key: const Key('rec-deload'), weeks: d.load.deloadWeeks)
              : _SuggestCard(key: const Key('rec-suggest'), s: d.suggestion),
        ),
        const SizedBox(height: 10),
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

  List<Widget> _empty(BuildContext context, WidgetRef ref, RecoveryData d) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final q = d.sleep?.quality;
    return [
      const SizedBox(height: 8),
      Container(
        height: 300,
        decoration: BoxDecoration(
          color: c.bgSurface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: c.borderStrong, width: 1.5),
        ),
        child: const Stack(
          children: [
            Positioned(left: 56, top: 20, child: RecoveryBody(front: true, width: 120)),
            Positioned(left: 196, top: 20, child: RecoveryBody(front: false, width: 120)),
          ],
        ),
      ),
      const SizedBox(height: 22),
      Center(
        child: Text(
          l.recoveryEmptyTitle(Recovery.minSessions - d.sessions),
          style: context.sqType.displayM.copyWith(fontSize: 30),
        ),
      ),
      const SizedBox(height: 4),
      Center(
        child: Text(
          l.recoveryEmptyBody,
          style: context.sqType.bodyM.copyWith(color: c.textSecondary),
        ),
      ),
      const SizedBox(height: 38),
      Text(l.recoveryEmptyKicker, style: context.sqType.caps.copyWith(color: c.textSecondary)),
      const SizedBox(height: 14),
      Row(
        spacing: 6,
        children: [
          for (var i = 1; i <= 4; i++)
            Expanded(
              child: QualityTile(
                key: Key('rec-q$i'),
                label: sleepQualityLabel(l, i),
                selected: q == i,
                height: 56,
                onTap: () async {
                  final def = d.defaults;
                  await ref
                      .read(recoveryRepositoryProvider)
                      .logSleep(quality: i, bed: def.bed, wake: def.wake);
                  unawaited(SqFeedback.setDone());
                },
              ),
            ),
        ],
      ),
    ];
  }
}

String sleepQualityLabel(AppLocalizations l, int q) =>
    [l.sleepQ1, l.sleepQ2, l.sleepQ3, l.sleepQ4][q - 1];

/// Colores del mapa de recuperación (Figma F15-01).
abstract final class RecoveryColors {
  static const ready = '#C6FF3D';
  static const recovering = '#4FB884';
  static const fatigued = '#FF6B3D';
  static const none = '#22342A';

  static String of(MuscleState? s) => switch (s) {
    MuscleState.ready => ready,
    MuscleState.recovering => recovering,
    MuscleState.fatigued => fatigued,
    null => none,
  };
}

/// Maniquí de frente o espalda con cada músculo coloreado por su estado.
class RecoveryBody extends StatelessWidget {
  const RecoveryBody({required this.front, required this.width, super.key, this.states});
  final bool front;
  final double width;

  /// null = vacío (todo apagado, F15-04).
  final Map<String, MuscleState>? states;

  static String recolor(String svg, Map<String, MuscleState>? states) => svg.replaceAllMapped(
    RegExp(r'<g id="m_([a-z_]+)"([^>]*?) fill="#[0-9A-Fa-f]{6}" stroke="#[0-9A-Fa-f]{6}"'),
    (m) {
      final col = RecoveryColors.of(states?[m[1]]);
      return '<g id="m_${m[1]}"${m[2]} fill="$col" stroke="$col"';
    },
  );

  @override
  Widget build(BuildContext context) {
    final asset = front ? 'assets/exercises/body_front.svg' : 'assets/exercises/body_back.svg';
    return SizedBox(
      width: width,
      height: width * 2,
      child: FutureBuilder<String>(
        future: BodyMap.load(context, asset),
        initialData: BodyMap.cached(asset),
        builder: (_, s) => s.hasData
            ? AnimatedSwitcher(
                duration: SqMotion.tab,
                child: SvgPicture.string(
                  recolor(s.data!, states),
                  key: ValueKey(Object.hash(front, states?.toString())),
                ),
              )
            : const SizedBox(),
      ),
    );
  }
}

class _MapCard extends StatelessWidget {
  const _MapCard({required this.states});
  final Map<String, MuscleState> states;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    Widget dot(String hex, String t) => Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 7,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: Color(int.parse('FF${hex.substring(1)}', radix: 16)),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        Text(t, style: context.sqType.bodyM.copyWith(fontSize: 13, color: c.textSecondary)),
      ],
    );
    return Container(
      key: const Key('rec-map'),
      height: 250,
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c.borderSubtle),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 36,
            top: 12,
            child: RecoveryBody(front: true, width: 112, states: states),
          ),
          Positioned(
            left: 194,
            top: 12,
            child: RecoveryBody(front: false, width: 112, states: states),
          ),
          Positioned(
            left: 12,
            top: 215,
            child: Row(
              spacing: 16,
              children: [
                dot(RecoveryColors.ready, l.recoveryReady),
                dot(RecoveryColors.recovering, l.recoveryRecovering),
                dot(RecoveryColors.fatigued, l.recoveryFatigued),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckCard extends StatelessWidget {
  const _CheckCard({
    required this.icon,
    required this.label,
    required this.child,
    this.onTap,
    super.key,
  });
  final String icon;
  final String label;
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final body = Container(
      height: 70,
      padding: const EdgeInsets.fromLTRB(14, 12, 10, 10),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: c.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 8,
            children: [
              SqIcon(icon, size: 20, color: c.accent),
              Text(label, style: context.sqType.caps.copyWith(color: c.textSecondary)),
            ],
          ),
          const Spacer(),
          child,
        ],
      ),
    );
    return onTap == null ? body : SqPressable(onTap: onTap!, child: body);
  }
}

class _SleepCard extends ConsumerWidget {
  const _SleepCard({required this.data});
  final RecoveryData data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final s = data.sleep;
    final mins = s == null ? null : (s.hours * 60).round();
    return _CheckCard(
      key: const Key('rec-sleep'),
      icon: SqIcons.luna,
      label: l.recoverySleep,
      onTap: () => showSleepSheet(context, data.defaults, current: s),
      child: Row(
        children: [
          Expanded(
            child: Text(
              mins == null
                  ? l.recoverySleepTap
                  : mins % 60 == 0
                  ? l.recoverySleepHours(mins ~/ 60)
                  : l.recoverySleepValue(mins ~/ 60, mins % 60),
              style: context.sqType.displayM.copyWith(
                fontSize: 22,
                color: mins == null ? c.textMuted : c.textPrimary,
              ),
            ),
          ),
          for (var i = 1; i <= 4; i++)
            Padding(
              padding: const EdgeInsets.only(left: 5),
              child: AnimatedContainer(
                duration: SqMotion.tab,
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: (s?.quality ?? 0) >= i ? c.accent : c.bgRaised,
                ),
              ),
            ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}

/// Energía en 1 toque: cada segmento es un nivel 1–5.
class _EnergyCard extends ConsumerWidget {
  const _EnergyCard({required this.level});
  final int? level;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    return _CheckCard(
      icon: SqIcons.rayo,
      label: l.recoveryEnergy,
      child: Row(
        spacing: 6,
        children: [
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
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: AnimatedContainer(
                      duration: SqMotion.tab,
                      curve: Curves.easeOutBack,
                      height: 16,
                      decoration: BoxDecoration(
                        color: (level ?? 0) >= i ? c.accent : c.bgRaised,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SuggestCard extends ConsumerWidget {
  const _SuggestCard({required this.s, super.key});
  final RoutineSuggestion? s;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final ink = c.textOnAccent;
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

    final card = Container(
      height: 130,
      decoration: BoxDecoration(color: c.accent, borderRadius: BorderRadius.circular(20)),
      child: Stack(
        children: [
          Positioned(
            left: 24,
            top: 24,
            right: s == null ? 24 : 92,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.recoverySuggestKicker, style: context.sqType.caps.copyWith(color: ink)),
                const SizedBox(height: 8),
                Text(
                  (s?.routine.name ?? l.recoveryRestTitle).toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.sqType.displayL.copyWith(fontSize: 40, color: ink, height: 1),
                ),
              ],
            ),
          ),
          Positioned(
            left: 24,
            top: 98,
            right: 88,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                body(),
                maxLines: 1,
                softWrap: false,
                style: context.sqType.bodyM.copyWith(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: ink,
                  height: 1.1,
                ),
              ),
            ),
          ),
          if (s != null)
            Positioned(
              right: 16,
              top: 48,
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(color: c.bgBase, borderRadius: BorderRadius.circular(20)),
                alignment: Alignment.center,
                child: SqIcon(
                  SqIcons.reproducir,
                  size: 26,
                  color: c.accent,
                  semanticLabel: l.recoveryStart(s.routine.name),
                ),
              ),
            ),
        ],
      ),
    );
    if (s == null) return card;
    return SqPressable(
      onTap: () {
        unawaited(SqFeedback.cta());
        unawaited(startWorkout(context, ref, s.routine.id));
      },
      child: card,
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
