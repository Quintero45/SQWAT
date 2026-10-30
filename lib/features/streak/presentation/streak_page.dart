import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../help/presentation/help_sheet.dart';
import '../../stats/data/stats_repository.dart';
import '../domain/streak.dart';

/// Detalle de racha (Figma F08-02): bloque Volt diagonal con el número gigante,
/// rejilla de las últimas 5 semanas y las 3 reglas.
class StreakPage extends ConsumerWidget {
  const StreakPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final stats = ref.watch(statsProvider).value;
    final r = stats?.streakResult;
    final today = DayKey.of(ref.read(statsRepositoryProvider).now());
    final ink = c.textOnAccent;
    return Scaffold(
      backgroundColor: c.bgBase,
      body: Stack(
        children: [
          // Polígono de Figma: (0,100) (390,100) (390,330) (0,380), bajo la barra.
          SafeArea(
            child: Transform.translate(
              offset: const Offset(0, -44),
              child: SqPolygon(
                points: const [Offset(0, 100), Offset(390, 100), Offset(390, 330), Offset(0, 380)],
                color: c.accent,
              ),
            ),
          ),
          Column(
            children: [
              SqTopBar(
                title: l.streakDetailTitle,
                onBack: () => context.pop(),
                actions: [
                  const HelpButton(HelpTopic.streak),
                  const SizedBox(width: 8),
                  SqIconButton(
                    key: const Key('streak-share'),
                    icon: SqIcons.compartir,
                    size: 44,
                    tooltip: l.share,
                    onPressed: () => context.push(Routes.shareStreak),
                  ),
                ],
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(SqSpace.screen, 8, SqSpace.screen, 24),
                  children: [
                    SizedBox(
                      height: 200,
                      child: Row(
                        children: [
                          SqCountUp(
                            value: (r?.current ?? 0).toDouble(),
                            text: '${r?.current ?? 0}',
                            style: context.sqType.displayXl.copyWith(
                              fontSize: 196,
                              height: 1,
                              color: ink,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    l.streakDaysBig(r?.current ?? 0).replaceAll('|', '\n'),
                                    style: context.sqType.displayM.copyWith(
                                      fontSize: 46,
                                      height: 1.05,
                                      color: ink,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  l.streakRecord(r?.best ?? 0),
                                  style: context.sqType.bodyM.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: ink,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 92),
                    Text(
                      l.last5Weeks.toUpperCase(),
                      style: context.sqType.caps.copyWith(color: c.textSecondary),
                    ),
                    const SizedBox(height: 12),
                    _Grid(days: r?.days ?? const {}, today: today),
                    const SizedBox(height: 26),
                    Text(
                      l.rules.toUpperCase(),
                      style: context.sqType.caps.copyWith(color: c.textSecondary),
                    ),
                    const SizedBox(height: 10),
                    _Rule(icon: SqIcons.check, color: c.accent, text: l.ruleTrain),
                    _Rule(icon: SqIcons.cerrar, color: c.danger, text: l.ruleMiss),
                    _Rule(icon: SqIcons.racha, color: c.accent, text: l.ruleFreeze),
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.only(left: 30),
                      child: Text(
                        (r?.freezeAvailable ?? true) ? l.freezeAvailable : l.freezeUsed,
                        key: const Key('freeze-state'),
                        style: context.sqType.label.copyWith(color: c.textMuted),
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

class _Grid extends StatelessWidget {
  const _Grid({required this.days, required this.today});
  final Map<DayKey, DayStatus> days;
  final DayKey today;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    // 5 filas (la última = esta semana), lunes primero.
    final monday = today.plus(1 - today.weekday);
    final start = monday.plus(-28);
    return Column(
      spacing: 8,
      children: [
        for (var w = 0; w < 5; w++)
          Row(
            spacing: 6,
            children: [
              for (var d = 0; d < 7; d++)
                Expanded(
                  child: Builder(
                    builder: (context) {
                      final day = start.plus(w * 7 + d);
                      final st = days[day];
                      final future = day.compareTo(today) > 0;
                      final color = switch (st) {
                        DayStatus.trained => c.accent,
                        DayStatus.rest => c.bgBrand,
                        DayStatus.frozen => c.bgBrand,
                        _ => future ? Colors.transparent : c.bgElevated,
                      };
                      return SqStagger(
                        index: w * 7 + d,
                        child: Container(
                          key: Key('cell-$day'),
                          height: 34,
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(8),
                            border: day == today && st != DayStatus.trained
                                ? Border.all(color: c.accent, width: 1.5)
                                : future
                                ? Border.all(color: c.bgElevated)
                                : null,
                          ),
                          child: st == DayStatus.frozen
                              ? Center(child: SqIcon(SqIcons.racha, size: 16, color: c.accent))
                              : null,
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
      ],
    );
  }
}

class _Rule extends StatelessWidget {
  const _Rule({required this.icon, required this.color, required this.text});
  final String icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        SqIcon(icon, size: 18, color: color),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: context.sqType.bodyM.copyWith(fontSize: 13, color: context.sq.textPrimary),
          ),
        ),
      ],
    ),
  );
}
