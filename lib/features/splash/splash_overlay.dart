import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../app/theme/sqwat_tokens.dart';
import '../../core/widgets/sq_shapes.dart';

/// F01-01 Splash: se muestra en cada arranque en frío encima del router
/// (~1,2 s: la W crece y aparece, el loader se llena) y luego se desvanece,
/// dejando ver onboarding (F01-02) u Hoy según el perfil.
///
/// La composición es el frame de Figma (390×844) tal cual, escalado con
/// `BoxFit.cover`, así las diagonales y textos quedan donde están en Figma.
class SplashOverlay extends StatefulWidget {
  const SplashOverlay({required this.child, super.key});

  final Widget child;

  /// Los tests lo apagan (flutter_test_config.dart) para no esperar 1,2 s en cada uno.
  static bool enabled = true;

  static const duration = Duration(milliseconds: 1200);
  static const fade = Duration(milliseconds: 300);

  @override
  State<SplashOverlay> createState() => _SplashOverlayState();
}

class _SplashOverlayState extends State<SplashOverlay> with SingleTickerProviderStateMixin {
  AnimationController? _c; // solo se crea si hay splash (no en tests)
  bool _visible = SplashOverlay.enabled;
  bool _gone = !SplashOverlay.enabled;

  @override
  void initState() {
    super.initState();
    if (_visible) {
      _c = AnimationController(vsync: this, duration: SplashOverlay.duration);
      _c!.forward().whenComplete(() {
        if (mounted) setState(() => _visible = false);
      });
    }
  }

  @override
  void dispose() {
    _c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_gone) return widget.child;
    return Stack(
      fit: StackFit.expand,
      children: [
        widget.child,
        AnimatedOpacity(
          opacity: _visible ? 1 : 0,
          duration: SplashOverlay.fade,
          onEnd: () => setState(() => _gone = true),
          child: IgnorePointer(
            ignoring: !_visible,
            child: SplashView(progress: _c!),
          ),
        ),
      ],
    );
  }
}

/// Dibujo estático de F01-01; [progress] (0→1) anima la W, el texto y el loader.
class SplashView extends StatelessWidget {
  const SplashView({this.progress = const AlwaysStoppedAnimation(1), super.key});

  final Animation<double> progress;

  // Polígonos exactos del SVG de Figma (coordenadas del frame 390×844).
  static const _band = [Offset(0, 560), Offset(390, 430), Offset(390, 844), Offset(0, 844)];
  static const _band2 = [Offset(0, 700), Offset(390, 600), Offset(390, 844), Offset(0, 844)];
  // Logo/Symbol: translate(105,250) scale(0.9).
  static final _w = [
    for (final p in const [
      [29.8, 22], [81.8, 22], [83.9, 112], [123.4, 58], [143.9, 112], [177.8, 22], //
      [229.8, 22], [162.2, 178], [116.2, 178], [107.9, 146], [88.2, 178], [42.2, 178],
    ])
      Offset(105 + p[0] * 0.9, 250 + p[1] * 0.9),
  ];

  @override
  Widget build(BuildContext context) {
    final grow = CurvedAnimation(
      parent: progress,
      curve: const Interval(0, .55, curve: Curves.easeOutBack),
    );
    final logoIn = CurvedAnimation(parent: progress, curve: const Interval(0, .4));
    final text = CurvedAnimation(
      parent: progress,
      curve: const Interval(.25, .7, curve: Curves.easeOut),
    );
    return ColoredBox(
      color: SqPalette.ink950,
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: 390,
          height: 844,
          child: Stack(
            key: const Key('splash'),
            children: [
              const Positioned.fill(
                child: SqPolygon(points: _band, color: SqPalette.volt500),
              ),
              const Positioned.fill(
                child: SqPolygon(points: _band2, color: Color(0xFFB6FF00)),
              ),
              Positioned.fill(
                child: FadeTransition(
                  opacity: logoIn,
                  child: ScaleTransition(
                    scale: grow.drive(Tween<double>(begin: .6, end: 1)),
                    alignment: const Alignment(0.13, -0.21),
                    child: SqPolygon(points: _w, color: SqPalette.volt500),
                  ),
                ),
              ),
              Positioned.fill(
                child: FadeTransition(
                  opacity: text,
                  child: SvgPicture.asset('assets/figma/splash_text.svg', fit: BoxFit.fill),
                ),
              ),
              // Loader: pista 100×4 en (145,800), relleno Ink.
              Positioned(
                left: 145,
                top: 800,
                width: 100,
                height: 4,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: ColoredBox(
                    color: const Color(0xFF1A2920),
                    child: AnimatedBuilder(
                      animation: progress,
                      builder: (_, _) => FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: progress.value,
                        child: const ColoredBox(color: SqPalette.ink950),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
