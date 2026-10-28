import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../stats/data/stats_repository.dart';
import '../../stats/domain/stats.dart';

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
    final l = AppLocalizations.of(context);
    final c = context.sq;
    showSqSheet<void>(
      context,
      title: a.title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: SqSpace.m,
        children: [
          Text(a.description, style: context.sqType.bodyL.copyWith(color: c.textSecondary)),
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
    final ink = c.textOnAccent;
    return Container(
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
            if (last)
              const Positioned.fill(
                child: CustomPaint(
                  painter: SqDiagonalPanel(
                    color: SqPalette.volt600,
                    topInset: 116,
                    bottomInset: 176,
                    corner: 22,
                  ),
                ),
              ),
            Positioned(
              right: 20,
              top: 32,
              child: SqMark(width: 80, color: last ? ink : c.bgRaised),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    last ? l.lastAchievement : l.nextAchievement,
                    style: context.sqType.caps.copyWith(color: last ? ink : c.accent),
                  ),
                  const Spacer(),
                  Text(
                    a.title,
                    style: context.sqType.displayXl.copyWith(
                      fontSize: 54,
                      height: 0.95,
                      color: last ? ink : c.textPrimary,
                    ),
                  ),
                  Text(
                    a.description,
                    style: context.sqType.bodyM.copyWith(
                      fontSize: 13,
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
    final on = a.unlocked;
    return Semantics(
      label: '${a.title}. ${on ? '' : AppLocalizations.of(context).locked}',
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
                  painter: _HexPainter(on ? c.accent : c.bgRaised),
                  child: Center(child: SqIcon(a.icon, color: on ? c.textOnAccent : c.textMuted)),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  a.title,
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

class _HexPainter extends CustomPainter {
  _HexPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size s) {
    // Hexágono de Figma: (53,14) (81,28) (81,58) (53,72) (25,58) (25,28) → caja 56×58.
    final p = Path()
      ..moveTo(28, 0)
      ..lineTo(56, 14)
      ..lineTo(56, 44)
      ..lineTo(28, 58)
      ..lineTo(0, 44)
      ..lineTo(0, 14)
      ..close();
    canvas.drawPath(p, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_HexPainter o) => o.color != color;
}
