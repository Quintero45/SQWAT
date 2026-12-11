import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqwat/core/brand/sqwat_mark.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../stats/data/stats_repository.dart';
import '../../stats/domain/stats.dart';
import '../domain/catalog.dart';
import 'unlock_modal.dart';

/// Logros (Figma "09 Logros" F08): tarjeta destacada + rejilla 3×n de insignias hexagonales.
class AchievementsPage extends ConsumerWidget {
  const AchievementsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final list = ref.watch(statsProvider).value?.achievements ?? const <Achievement>[];
    final unlocked = list.where((a) => a.unlocked).toList()
      ..sort((a, b) => (b.unlockedAt ?? DateTime(0)).compareTo(a.unlockedAt ?? DateTime(0)));
    final featured = unlocked.firstOrNull ?? list.where((a) => !a.unlocked).firstOrNull;
    return Scaffold(
      backgroundColor: c.bgBase,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(SqSpace.screen, 24, SqSpace.screen, 24),
          children: [
            SqPageHeader(
              kicker: l.unlockedOf(unlocked.length, list.length),
              title: l.achievementsTitle,
            ),
            const SizedBox(height: 16),
            if (featured != null) _Featured(a: featured, last: unlocked.isNotEmpty),
            const SizedBox(height: 20),
            LayoutBuilder(
              builder: (context, box) {
                final w = (box.maxWidth - 24) / 3;
                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    for (final (i, a) in list.indexed)
                      SqStagger(
                        index: i,
                        child: SizedBox(
                          width: w,
                          child: _Badge(a: a, onTap: () => _detail(context, a)),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _detail(BuildContext context, Achievement a) {
    if (a.unlocked) {
      showAchievementUnlocked(context, achievementCatalog.firstWhere((d) => d.id == a.id));
      return;
    }
    final l = AppLocalizations.of(context);
    final c = context.sq;
    showSqSheet<void>(
      context,
      title: l.achTitle(a.id, fallback: a.title),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: SqSpace.m,
        children: [
          Text(
            l.achDesc(a.id, fallback: a.description),
            style: context.sqType.bodyL.copyWith(color: c.textSecondary),
          ),
          Text(
            a.unlocked && a.unlockedAt != null
                ? l.unlockedOn('${a.unlockedAt!.day}/${a.unlockedAt!.month}/${a.unlockedAt!.year}')
                : l.locked,
            style: context.sqType.kicker.copyWith(color: a.unlocked ? c.accent : c.textMuted),
          ),
        ],
      ),
    );
  }
}

class _Featured extends StatelessWidget {
  const _Featured({required this.a, required this.last});
  final Achievement a;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final title = l.achTitle(a.id, fallback: a.title);
    final desc = l.achDesc(a.id, fallback: a.description);
    final ink = c.textOnAccent;
    final fg = last ? ink : c.textPrimary;
    final at = a.unlockedAt;
    final caps = context.sqType.caps.copyWith(color: last ? ink : c.accent);
    // F21-01: título máx. 214 px y 2 líneas (se encoge si hace falta); la W va recortada
    // al borde derecho, SIEMPRE detrás del texto.
    return Semantics(
      container: true,
      label: '${last ? l.lastAchievement : l.nextAchievement}. $title. $desc',
      child: ExcludeSemantics(
        child: Container(
          key: const Key('ach-featured'),
          height: 150,
          decoration: BoxDecoration(
            color: last ? c.accent : c.bgElevated,
            borderRadius: BorderRadius.circular(22),
            border: last ? null : Border.all(color: c.borderSubtle),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Stack(
              children: [
                // Isotipo oficial recortado por el borde derecho (F21-01: x=258/342, y=40).
                Positioned.fill(
                  child: LayoutBuilder(
                    builder: (_, k) => Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          left: k.maxWidth * 249 / 342,
                          top: 31,
                          child: SqwatMark(
                            width: 128,
                            color: last ? const Color(0x1F000000) : c.bgRaised,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(last ? l.lastAchievement : l.nextAchievement, style: caps),
                          ),
                          if (last && at != null)
                            Text(
                              '${at.day.toString().padLeft(2, '0')} ${l.monthShort(at.month).toUpperCase()}',
                              style: context.sqType.bodyM.copyWith(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: ink,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: FitTitle(
                            title.toUpperCase(),
                            style: context.sqType.displayXl.copyWith(
                              fontSize: 40,
                              height: 0.92,
                              color: fg,
                            ),
                            maxWidth: 214,
                          ),
                        ),
                      ),
                      Text(
                        desc,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.sqType.bodyM.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: last ? ink : c.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Título que cabe en [maxWidth] y [maxLines]: baja el tamaño de 2 en 2 hasta [minSize].
class FitTitle extends StatelessWidget {
  const FitTitle(
    this.text, {
    super.key,
    required this.style,
    required this.maxWidth,
    this.maxLines = 2,
    this.minSize = 24,
  });
  final String text;
  final TextStyle style;
  final double maxWidth;
  final int maxLines;
  final double minSize;

  static double fit(
    String text,
    TextStyle style,
    double maxWidth,
    int maxLines,
    double minSize,
    TextScaler scaler,
  ) {
    var size = style.fontSize ?? 40;
    while (size > minSize) {
      final tp = TextPainter(
        text: TextSpan(
          text: text,
          style: style.copyWith(fontSize: size),
        ),
        maxLines: maxLines,
        textDirection: TextDirection.ltr,
        textScaler: scaler,
      )..layout(maxWidth: maxWidth);
      final over = tp.didExceedMaxLines || tp.width > maxWidth + .5;
      tp.dispose();
      if (!over) break;
      size -= 2;
    }
    return size;
  }

  @override
  Widget build(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    final size = fit(text, style, maxWidth, maxLines, minSize, scaler);
    return SizedBox(
      width: maxWidth,
      child: Text(
        text,
        maxLines: maxLines,
        overflow: TextOverflow.ellipsis,
        style: style.copyWith(fontSize: size),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.a, required this.onTap});
  final Achievement a;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final title = l.achTitle(a.id, fallback: a.title);
    final on = a.unlocked;
    return Semantics(
      label: '$title. ${on ? '' : l.locked}',
      button: true,
      child: SqPressable(
        onTap: onTap,
        child: Container(
          height: 116,
          decoration: BoxDecoration(
            color: on ? c.bgElevated : c.bgSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: on ? c.borderSubtle : c.bgRaised),
          ),
          child: Column(
            children: [
              const SizedBox(height: 14),
              SizedBox(
                width: 56,
                height: 58,
                child: CustomPaint(
                  painter: SqHexagon(color: on ? c.accent : c.bgRaised),
                  child: Center(child: SqIcon(a.icon, color: on ? c.textOnAccent : c.textMuted)),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: context.sqType.title.copyWith(
                    fontSize: 15,
                    color: on ? c.textPrimary : c.textMuted,
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
