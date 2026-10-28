import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../library/presentation/exercise_sheet_widgets.dart';
import '../data/muscle_volume.dart';

Color muscleColor(BuildContext context, int n) => n >= MuscleWeek.high
    ? context.sq.accent
    : n >= MuscleWeek.mid
    ? SqPalette.moss300
    : SqPalette.ember500;

/// Barra "Pecho ▬▬▬▬▭▭ 14": zona objetivo (10–20) enmarcada.
class MuscleBar extends StatelessWidget {
  const MuscleBar({required this.muscle, required this.sets, super.key, this.compact = false});
  final String muscle;
  final int sets;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final col = muscleColor(context, sets);
    final h = compact ? 8.0 : 12.0;
    final v = (sets / 20).clamp(0.04, 1.0);
    return Padding(
      padding: EdgeInsets.only(bottom: compact ? 10 : 18),
      child: Row(
        children: [
          SizedBox(
            width: compact ? 82 : 106,
            child: Text(
              l.muscle(muscle),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.sqType.bodyM.copyWith(
                fontSize: compact ? 13 : 15,
                fontWeight: FontWeight.w700,
                color: c.textPrimary,
              ),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (_, k) => Stack(
                children: [
                  Container(
                    height: h,
                    decoration: BoxDecoration(
                      color: c.bgRaised,
                      borderRadius: BorderRadius.circular(h),
                    ),
                  ),
                  if (!compact)
                    Positioned(
                      left: k.maxWidth * 0.5,
                      right: 0,
                      child: Container(
                        height: h + 6,
                        transform: Matrix4.translationValues(0, -3, 0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: c.borderSubtle),
                        ),
                      ),
                    ),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: v),
                    duration: context.reduceMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 600),
                    curve: Curves.easeOutCubic,
                    builder: (_, t, _) => Container(
                      width: k.maxWidth * t,
                      height: h,
                      decoration: BoxDecoration(color: col, borderRadius: BorderRadius.circular(h)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            width: compact ? 28 : 46,
            child: Text(
              '$sets',
              textAlign: TextAlign.right,
              style: context.sqType.title.copyWith(fontSize: compact ? 15 : 18, color: col),
            ),
          ),
        ],
      ),
    );
  }
}

/// F17-09 · Series por músculo: semana actual o pasada.
class MuscleSetsPage extends ConsumerStatefulWidget {
  const MuscleSetsPage({super.key});

  @override
  ConsumerState<MuscleSetsPage> createState() => _MuscleSetsPageState();
}

class _MuscleSetsPageState extends ConsumerState<MuscleSetsPage> {
  int _back = 0;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final w = ref.watch(muscleWeekProvider(_back)).value;
    return Scaffold(
      backgroundColor: c.bgBase,
      appBar: SqTopBar(title: l.musclesTitle, onBack: () => context.pop()),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(SqSpace.screen, 8, SqSpace.screen, 24),
        children: [
          SqSegmented<int>(
            key: const Key('muscles-week'),
            options: const [0, 1],
            selected: _back,
            labelOf: (i) => i == 0 ? l.musclesThisWeek : l.musclesLastWeek,
            onChanged: (i) {
              SqFeedback.tap();
              setState(() => _back = i);
            },
          ),
          const SizedBox(height: 16),
          BodyMap(
            key: ValueKey('map-$_back'),
            muscles: const [],
            roleMap: w?.roles ?? const {},
            legend: [l.musclesLegendHigh, l.musclesLegendMid, l.musclesLegendLow],
          ),
          const SizedBox(height: 22),
          if (w != null && w.total == 0)
            Text(l.musclesEmpty, style: context.sqType.bodyM.copyWith(color: c.textMuted))
          else if (w != null)
            for (final e in w.sorted)
              MuscleBar(key: Key('mbar-${e.key}'), muscle: e.key, sets: e.value),
        ],
      ),
    );
  }
}

/// F17-10 · Tarjeta de Hoy: mini mapa + 4 músculos y aviso del que va bajo.
class TodayMuscleCard extends ConsumerWidget {
  const TodayMuscleCard({super.key});

  static List<MapEntry<String, int>> pick(MuscleWeek w) {
    final top = w.sorted.take(3).toList();
    final lag = w.lagging;
    if (lag != null && !top.any((e) => e.key == lag)) top.add(MapEntry(lag, w.sets[lag] ?? 0));
    return top;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final w = ref.watch(muscleWeekProvider(0)).value;
    if (w == null || w.total == 0) return const SizedBox.shrink();
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final roles = w.roles;
    Widget side(String asset) => SizedBox(
      width: 56,
      height: 140,
      child: FutureBuilder<String>(
        future: BodyMap.load(context, asset),
        initialData: BodyMap.cached(asset),
        builder: (_, s) =>
            s.hasData ? SvgPicture.string(BodyMap.recolor(s.data!, roles)) : const SizedBox(),
      ),
    );
    final lag = w.lagging;
    return Column(
      children: [
        SqPressable(
          key: const Key('today-muscles'),
          onTap: () => context.push(Routes.muscleSets),
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 14, 10),
            decoration: BoxDecoration(
              color: c.bgSurface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: c.borderSubtle),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l.musclesCardTitle,
                        style: context.sqType.caps.copyWith(color: c.textSecondary),
                      ),
                    ),
                    SqIcon(SqIcons.chevron, size: 18, color: c.textMuted),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    side('assets/exercises/body_front.svg'),
                    const SizedBox(width: 10),
                    side('assets/exercises/body_back.svg'),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        children: [
                          for (final e in pick(w))
                            MuscleBar(muscle: e.key, sets: e.value, compact: true),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (lag != null) ...[
          const SizedBox(height: 12),
          Container(
            key: const Key('today-muscles-low'),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: SqPalette.moss900,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const SqIcon(SqIcons.info, size: 20, color: SqPalette.moss300),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l.musclesLow(l.muscle(lag), 3),
                    style: context.sqType.bodyM.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: c.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
