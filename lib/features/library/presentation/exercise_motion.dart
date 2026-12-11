import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/brand/sqwat_mark.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/exercise_illustrations.g.dart';

/// Ilustraciones 3D de la Fase 7B: `assets/exercises/illus/<id>_<n>.webp`
/// (1 a 3 cuadros; 720×900). El mapa lo genera tool/gen_illustrations.py.
abstract final class ExerciseIllustrations {
  static const dir = 'assets/exercises/illus';

  /// Rutas de los cuadros en orden (_1, _2, _3). Vacío si no hay imagen.
  static List<String> framesFor(String exerciseId) => [
    for (final n in kExerciseIllustrationFrames[exerciseId] ?? const <int>[])
      '$dir/${exerciseId}_$n.webp',
  ];

  /// Primer cuadro, para miniaturas estáticas en listas.
  static String? thumbFor(String exerciseId) {
    final f = framesFor(exerciseId);
    return f.isEmpty ? null : f.first;
  }

  static const aspect = 720 / 900;
}

/// Animación del movimiento: alterna en bucle inicio → final (→ tercer cuadro)
/// con fundido suave y un leve zoom para dar sensación de movimiento.
///
/// Aprenderás: `AnimatedSwitcher` hace el crossfade; un `Timer` decide cuándo
/// cambiar de pose y `precacheImage` decodifica la siguiente antes de mostrarla
/// para que no parpadee.
class ExerciseMotion extends StatefulWidget {
  const ExerciseMotion({required this.exerciseId, super.key, this.frames, this.borderRadius = 18});

  final String exerciseId;

  /// Para tests: cuadros explícitos en lugar del mapa generado.
  final List<String>? frames;
  final double borderRadius;

  static const fade = Duration(milliseconds: 700);
  static const hold = Duration(milliseconds: 900);
  static Duration get step => fade + hold;

  @override
  State<ExerciseMotion> createState() => ExerciseMotionState();
}

@visibleForTesting
class ExerciseMotionState extends State<ExerciseMotion> with SingleTickerProviderStateMixin {
  int index = 0;
  bool paused = false;
  Timer? _t;
  late final AnimationController _drift = AnimationController(
    vsync: this,
    duration: ExerciseMotion.step,
  );

  List<String> get frames => widget.frames ?? ExerciseIllustrations.framesFor(widget.exerciseId);
  bool get _reduce => context.reduceMotion;
  bool get animating => !paused && !_reduce;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _restart();
    _precacheNext();
  }

  @override
  void didUpdateWidget(ExerciseMotion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.exerciseId != widget.exerciseId) {
      index = 0;
      _restart();
    }
  }

  @override
  void dispose() {
    _t?.cancel();
    _drift.dispose();
    super.dispose();
  }

  void _restart() {
    _t?.cancel();
    if (!animating || frames.isEmpty) {
      _drift.stop();
      return;
    }
    // 1 cuadro (isométricos): "respiración" sutil; varios: zoom lento por pose.
    _drift.repeat(reverse: frames.length == 1);
    if (frames.length > 1) {
      _t = Timer.periodic(ExerciseMotion.step, (_) => _advance());
    }
  }

  void _advance() {
    if (!mounted) return;
    setState(() => index = (index + 1) % frames.length);
    if (frames.length > 1) _drift.forward(from: 0);
    _precacheNext();
  }

  void _precacheNext() {
    final f = frames;
    if (f.length < 2) return;
    precacheImage(AssetImage(f[(index + 1) % f.length]), context, onError: (_, _) {});
  }

  void toggle() {
    HapticFeedback.selectionClick();
    setState(() => paused = !paused);
    _restart();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final f = frames;
    final l = AppLocalizations.of(context);
    final single = f.length == 1;
    Widget frame(String a) => Image.asset(
      a,
      key: ValueKey(a),
      fit: BoxFit.cover,
      gaplessPlayback: true,
      errorBuilder: (_, _, _) => const IllustrationPlaceholder(),
    );
    final body = f.isEmpty
        ? const IllustrationPlaceholder()
        : AnimatedBuilder(
            animation: _drift,
            builder: (context, child) {
              final v = Curves.easeInOut.transform(_drift.value);
              // Leve zoom (≤3 %) y deriva vertical: se siente el movimiento.
              final s = single ? 1 + 0.02 * v : 1.0 + 0.03 * v;
              final dy = single ? 0.0 : -4 * v;
              return Transform.translate(
                offset: Offset(0, dy),
                child: Transform.scale(scale: s, child: child),
              );
            },
            child: AnimatedSwitcher(
              duration: ExerciseMotion.fade,
              switchInCurve: Curves.easeInOut,
              switchOutCurve: Curves.easeInOut,
              layoutBuilder: (cur, prev) => Stack(fit: StackFit.expand, children: [...prev, ?cur]),
              child: frame(f[index]),
            ),
          );
    return Semantics(
      button: f.length > 1,
      label: paused ? l.motionResumeLabel : l.motionPauseLabel,
      child: GestureDetector(
        key: const Key('motion-toggle'),
        onTap: f.length > 1 && !_reduce ? toggle : null,
        child: AspectRatio(
          aspectRatio: ExerciseIllustrations.aspect,
          child: Container(
            decoration: BoxDecoration(
              color: SqPalette.ink950,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(color: c.borderSubtle),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                body,
                if (f.length > 1)
                  Positioned(
                    left: 12,
                    right: 12,
                    bottom: 12,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 6,
                      children: [
                        for (var i = 0; i < f.length; i++)
                          AnimatedContainer(
                            duration: ExerciseMotion.fade,
                            curve: Curves.easeInOut,
                            width: i == index ? 22 : 8,
                            height: 4,
                            decoration: BoxDecoration(
                              color: i == index
                                  ? SqPalette.volt500
                                  : SqPalette.volt500.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                      ],
                    ),
                  ),
                if (paused)
                  const Positioned(
                    right: 12,
                    top: 12,
                    child: Icon(
                      Icons.pause_circle_filled,
                      key: Key('motion-paused'),
                      color: SqPalette.volt500,
                      size: 28,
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

/// Miniatura estática (_1) para listas; placeholder de marca si no hay imagen.
class ExerciseThumb extends StatelessWidget {
  const ExerciseThumb({required this.exerciseId, super.key, this.width = 44});

  final String exerciseId;
  final double width;

  @override
  Widget build(BuildContext context) {
    final a = ExerciseIllustrations.thumbFor(exerciseId);
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: width,
        height: width / ExerciseIllustrations.aspect,
        child: a == null
            ? const IllustrationPlaceholder(small: true)
            : Image.asset(
                a,
                fit: BoxFit.cover,
                cacheWidth: (width * 3).round(),
                errorBuilder: (_, _, _) => const IllustrationPlaceholder(small: true),
              ),
      ),
    );
  }
}

/// Fondo Ink con la W oficial en Volt tenue.
class IllustrationPlaceholder extends StatelessWidget {
  const IllustrationPlaceholder({super.key, this.small = false});

  final bool small;

  @override
  Widget build(BuildContext context) => ColoredBox(
    key: const Key('illus-placeholder'),
    color: SqPalette.ink950,
    child: Center(
      child: SqwatMark(width: small ? 22 : 72, color: SqPalette.volt500.withValues(alpha: 0.35)),
    ),
  );
}
