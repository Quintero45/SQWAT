import 'package:flutter/material.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';

/// F10-04: no queda espacio para fotos. Los entrenos siguen guardándose
/// (la BD ocupa muy poco); "Liberar espacio" vuelve a las fotos para borrar.
Future<void> showNoSpace(BuildContext context) => Navigator.of(
  context,
  rootNavigator: true,
).push(MaterialPageRoute<void>(fullscreenDialog: true, builder: (_) => const NoSpacePage()));

class NoSpacePage extends StatelessWidget {
  const NoSpacePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    const orange = Color(0xFFFF6B35);
    return Scaffold(
      backgroundColor: c.bgBase,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    child: ClipPath(
                      clipper: _Band(),
                      child: ColoredBox(color: c.bgElevated),
                    ),
                  ),
                  Center(
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.6, end: 1),
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.elasticOut,
                      builder: (_, s, child) => Transform.scale(scale: s, child: child),
                      child: Container(
                        width: 200,
                        height: 240,
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                        decoration: BoxDecoration(
                          color: c.bgRaised.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(26),
                          border: Border.all(color: c.borderSubtle),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1C2B22),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                alignment: Alignment.bottomCenter,
                                child: FractionallySizedBox(
                                  heightFactor: 0.72,
                                  widthFactor: 1,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: orange,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      l.fullWord,
                                      style: context.sqType.displayXl.copyWith(
                                        fontSize: 40,
                                        color: c.bgBase,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Container(
                              height: 8,
                              decoration: BoxDecoration(
                                color: orange,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(l.noSpaceTitle, style: context.sqType.displayXl.copyWith(fontSize: 52)),
            const SizedBox(height: 10),
            Text(
              l.noSpaceBody,
              key: const Key('no-space-body'),
              textAlign: TextAlign.center,
              style: context.sqType.bodyL.copyWith(color: c.textSecondary),
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.fromLTRB(SqSpace.screen, 0, SqSpace.screen, 16),
              child: Column(
                spacing: 12,
                children: [
                  SqButton(
                    key: const Key('free-space'),
                    label: l.freeSpace,
                    onPressed: () => Navigator.pop(context),
                  ),
                  SqButton(
                    key: const Key('later'),
                    label: l.later,
                    variant: SqButtonVariant.ghost,
                    onPressed: () => Navigator.pop(context),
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

/// Banda diagonal del fondo (como en Figma).
class _Band extends CustomClipper<Path> {
  @override
  Path getClip(Size s) => Path()
    ..moveTo(0, s.height * 0.12)
    ..lineTo(s.width, 0)
    ..lineTo(s.width, s.height * 0.92)
    ..lineTo(0, s.height)
    ..close();

  @override
  bool shouldReclip(_Band old) => false;
}
