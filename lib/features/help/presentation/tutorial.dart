import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';

/// Tutorial F19-01…05: 5 tarjetas que se pueden saltar. Lo usa el onboarding
/// al final y Ajustes › Ver tutorial.
class TutorialFlow extends StatefulWidget {
  const TutorialFlow({required this.onDone, super.key});

  final VoidCallback onDone;

  @override
  State<TutorialFlow> createState() => _TutorialFlowState();
}

class _TutorialFlowState extends State<TutorialFlow> {
  final _pc = PageController();
  int _i = 0;

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  void _next() {
    if (_i == 4) return widget.onDone();
    if (context.reduceMotion) {
      _pc.jumpToPage(_i + 1);
    } else {
      _pc.nextPage(duration: const Duration(milliseconds: 280), curve: Curves.easeOutCubic);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final cards = [
      (l.tut1Kicker, l.tut1Title, l.tut1Body),
      (l.tut2Kicker, l.tut2Title, l.tut2Body),
      (l.tut3Kicker, l.tut3Title, l.tut3Body),
      (l.tut4Kicker, l.tut4Title, l.tut4Body),
      (l.tut5Kicker, l.tut5Title, l.tut5Body),
    ];
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 24,
              child: Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  key: const Key('tut-skip'),
                  onTap: widget.onDone,
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Text(
                      l.skip.toUpperCase(),
                      style: context.sqType.caps.copyWith(
                        fontSize: 12,
                        letterSpacing: 1.5,
                        color: c.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: PageView.builder(
                controller: _pc,
                itemCount: 5,
                onPageChanged: (i) => setState(() => _i = i),
                itemBuilder: (context, i) {
                  final (k, t, b) = cards[i];
                  return Column(
                    key: Key('tut-$i'),
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Flexible(
                        child: Center(
                          child: AspectRatio(aspectRatio: 342 / 330, child: _TutArt(i)),
                        ),
                      ),
                      const SizedBox(height: 40),
                      Text(
                        l.tutStep(i + 1, 5, k).toUpperCase(),
                        style: context.sqType.kicker.copyWith(color: c.accent),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        t.split('|').join('\n').toUpperCase(),
                        style: context.sqType.displayL.copyWith(fontSize: 46, height: .95),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        b,
                        style: context.sqType.bodyM.copyWith(
                          fontSize: 15,
                          height: 22 / 15,
                          color: c.textSecondary,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Row(
              children: [
                for (var k = 0; k < 5; k++)
                  AnimatedContainer(
                    duration: SqMotion.tab,
                    width: k == _i ? 28 : 8,
                    height: 6,
                    margin: const EdgeInsets.only(right: 6),
                    decoration: BoxDecoration(
                      color: k == _i ? c.accent : c.borderStrong,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 26),
            SqButton(
              key: const Key('tut-next'),
              label: _i == 4 ? l.tutStart : l.next,
              onPressed: _next,
            ),
          ],
        ),
      ),
    );
  }
}

/// Arte de cada tarjeta (342×330 en Figma), en coordenadas del gen.py − (24,100).
class _TutArt extends StatelessWidget {
  const _TutArt(this.i);

  final int i;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    TextStyle d(double s, [Color? col]) =>
        context.sqType.displayM.copyWith(fontSize: s, height: 1, color: col ?? c.textPrimary);
    TextStyle m(double s, Color col, [double ls = 0]) => context.sqType.bodyM.copyWith(
      fontSize: s,
      height: 1,
      fontWeight: FontWeight.w700,
      color: col,
      letterSpacing: ls,
    );
    // Texto centrado cuya línea base cae en y (coordenada de Figma de la tarjeta).
    Widget mid(double y, double size, Widget child) => Positioned(
      left: 0,
      right: 0,
      top: y - size * .82,
      child: Center(child: child),
    );
    final children = switch (i) {
      0 => [
        mid(200, 96, Text('SQWAT', style: d(96, c.accent))),
        Positioned(left: 86, width: 170, top: 227, height: 6, child: ColoredBox(color: c.accent)),
      ],
      1 => [
        Positioned(
          left: 36,
          top: 100,
          width: 270,
          height: 70,
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(color: c.accent, borderRadius: BorderRadius.circular(18)),
            child: Text(l.tut2Art.toUpperCase(), style: d(28, c.textOnAccent)),
          ),
        ),
        Positioned(
          left: 220,
          top: 164,
          child: Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: c.accent.withValues(alpha: .6), width: 3),
            ),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(color: c.textPrimary, shape: BoxShape.circle),
            ),
          ),
        ),
        mid(270, 14, Text(l.tut2Hint, style: m(14, c.textSecondary))),
      ],
      2 => [
        mid(90, 30, Text('3 × 10 × 50 kg', style: d(30))),
        mid(122, 12, Text(l.tut3Formula, style: m(12, c.textMuted))),
        Positioned(left: 170, top: 140, width: 3, height: 30, child: ColoredBox(color: c.accent)),
        mid(240, 80, Text('1.500', style: d(80, c.accent))),
        mid(274, 14, Text(l.tut3Kicker.toUpperCase(), style: m(14, c.textPrimary, 2))),
      ],
      3 => [
        mid(90, 30, Text('80 kg × 8 reps', style: d(30))),
        mid(122, 12, Text('Epley: 80 × (1 + 8/30)', style: m(12, c.textMuted))),
        mid(230, 76, Text('≈101 kg', style: d(76, c.accent))),
        mid(268, 12, Text(l.tut4Use, style: m(12, c.textSecondary))),
      ],
      _ => [
        for (var k = 0; k < 7; k++)
          Positioned(
            left: 28 + k * 41,
            top: 70,
            width: 33,
            height: 33,
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: k < 5 ? c.accent : c.bgRaised,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Text('LMXJVSD'[k], style: m(12, k < 5 ? c.textOnAccent : c.textMuted)),
            ),
          ),
        Positioned(
          left: 26,
          width: 120,
          top: 190 - 64 * .82,
          child: Center(child: Text('12', style: d(64, c.accent))),
        ),
        Positioned(
          left: 26,
          width: 120,
          top: 206,
          child: Center(child: Text(l.tutWeeks.toUpperCase(), style: m(11, c.textPrimary, 1.5))),
        ),
        for (final (k, (name, col)) in [
          (l.tutLeg, c.danger),
          (l.tutChest, const Color(0xFFFFB547)),
          (l.tutBack, c.accent),
        ].indexed)
          Positioned(
            left: 189,
            top: 151 + k * 30.0,
            child: Row(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(color: col, shape: BoxShape.circle),
                ),
                const SizedBox(width: 9),
                Text(name, style: m(13, c.textPrimary)),
              ],
            ),
          ),
      ],
    };
    return Container(
      decoration: BoxDecoration(
        color: c.bgSurface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: c.borderSubtle),
      ),
      child: FittedBox(
        child: SizedBox(width: 342, height: 330, child: Stack(children: children)),
      ),
    );
  }
}

/// Ajustes › Ver tutorial.
class TutorialPage extends ConsumerWidget {
  const TutorialPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      Scaffold(body: TutorialFlow(onDone: () => context.pop()));
}
