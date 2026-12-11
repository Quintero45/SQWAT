import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../workout/presentation/workout_widgets.dart';
import '../data/achievements_repository.dart';
import '../domain/catalog.dart';

/// Evalúa logros y celebra los nuevos (F08-03), uno tras otro, una sola vez.
Future<void> celebrateAchievements(BuildContext context, WidgetRef ref) async {
  final repo = ref.read(achievementsRepositoryProvider);
  await repo.sync(seen: false);
  for (final d in await repo.unseen()) {
    if (!context.mounted) return;
    await repo.markSeen(d.id);
    if (!context.mounted) return;
    await showAchievementUnlocked(context, d);
  }
}

Future<void> showAchievementUnlocked(BuildContext context, AchievementDef d) {
  SqFeedback.pr();
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: d.title,
    barrierColor: const Color(0xB3000000),
    transitionDuration: const Duration(milliseconds: 520),
    pageBuilder: (_, _, _) => _UnlockCard(d: d),
    transitionBuilder: (_, a, _, child) => FadeTransition(
      opacity: CurvedAnimation(parent: a, curve: const Interval(0, 0.4)),
      child: ScaleTransition(
        scale: Tween(
          begin: 0.85,
          end: 1.0,
        ).animate(CurvedAnimation(parent: a, curve: Curves.easeOutBack)),
        child: child,
      ),
    ),
  );
}

/// Figma F08-03: tarjeta Volt 342×500 con diagonal, hexágono negro y CTA.
class _UnlockCard extends StatelessWidget {
  const _UnlockCard({required this.d});
  final AchievementDef d;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    const ink = SqPalette.ink950;
    return Stack(
      children: [
        const Positioned.fill(child: IgnorePointer(child: SqConfetti())),
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Material(
              type: MaterialType.transparency,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 342),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(40),
                    bottomLeft: Radius.circular(28),
                    bottomRight: Radius.circular(28),
                  ),
                  child: CustomPaint(
                    painter: _Diagonal(),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 30, 24, 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l.achievementUnlocked,
                            style: context.sqType.kicker.copyWith(color: ink, fontSize: 13),
                          ),
                          const SizedBox(height: 26),
                          TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0, end: 1),
                            duration: const Duration(milliseconds: 900),
                            curve: Curves.elasticOut,
                            builder: (_, v, child) =>
                                Transform.scale(scale: 0.6 + 0.4 * v, child: child),
                            child: SizedBox(
                              width: 160,
                              height: 175,
                              child: CustomPaint(
                                painter: const SqHexagon(color: ink),
                                child: Center(
                                  child: SqIcon(d.icon, size: 58, color: SqPalette.volt500),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          FittedBox(
                            child: Text(
                              l.achTitle(d.id, fallback: d.title),
                              style: context.sqType.displayXl.copyWith(
                                fontSize: 64,
                                height: 1,
                                color: ink,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            l.achDesc(d.id, fallback: d.description),
                            textAlign: TextAlign.center,
                            style: context.sqType.bodyL.copyWith(
                              color: ink,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 40),
                          SqPressable(
                            key: const Key('unlock-share'),
                            onTap: () {
                              // F14-04: el arte del logro ya está listo; 1 toque más y se comparte.
                              final router = GoRouter.of(context);
                              Navigator.of(context).pop();
                              unawaited(router.push(Routes.shareAchievement(d.id)));
                            },
                            child: Container(
                              height: 50,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: SqPalette.ink800,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: const Color(0xFF3A4A40), width: 2),
                              ),
                              child: Text(
                                l.share.toUpperCase(),
                                style: context.sqType.title.copyWith(
                                  color: SqPalette.bone50,
                                  fontSize: 21,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: Text(
                              l.achievementContinue,
                              style: context.sqType.bodyL.copyWith(
                                color: ink,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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

class _Diagonal extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    canvas.drawRect(Offset.zero & s, Paint()..color = SqPalette.volt600);
    final p = Path()
      ..moveTo(0, 0)
      ..lineTo(s.width * 0.55, 0)
      ..lineTo(s.width * 0.28, s.height)
      ..lineTo(0, s.height)
      ..close();
    canvas.drawPath(p, Paint()..color = SqPalette.volt500);
  }

  @override
  bool shouldRepaint(_Diagonal o) => false;
}
