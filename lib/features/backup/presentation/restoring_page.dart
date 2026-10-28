import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/backup_service.dart';

/// Abre "Restaurando" (F10-05) a pantalla completa mientras corre [job].
/// Devuelve true si terminó bien. No se puede cerrar con "atrás".
Future<bool> showRestoring(
  BuildContext context,
  Future<void> Function(RestoreProgress onProgress) job,
) async {
  final r = await Navigator.of(context, rootNavigator: true).push<bool>(
    PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (_, _, _) => _RestoringPage(job: job),
      transitionsBuilder: (_, a, _, child) => FadeTransition(opacity: a, child: child),
    ),
  );
  return r ?? false;
}

class _RestoringPage extends StatefulWidget {
  const _RestoringPage({required this.job});
  final Future<void> Function(RestoreProgress onProgress) job;

  @override
  State<_RestoringPage> createState() => _RestoringPageState();
}

class _RestoringPageState extends State<_RestoringPage> {
  RestoreStep _step = RestoreStep.verified;
  double _f = 0;
  int _done = 0;
  int _total = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_go());
  }

  Future<void> _go() async {
    var ok = true;
    try {
      await widget.job((step, f, done, total) {
        if (!mounted) return;
        setState(() {
          _step = step;
          _f = f;
          _done = done;
          _total = total;
        });
      });
    } on Object catch (e) {
      debugPrint('restore: $e');
      ok = false;
    }
    if (ok) unawaited(SqFeedback.pr());
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (mounted) Navigator.of(context).pop(ok);
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    child: RestoringView(step: _step, fraction: _f, done: _done, total: _total),
  );
}

class RestoringView extends StatelessWidget {
  const RestoringView({
    required this.step,
    required this.fraction,
    required this.done,
    required this.total,
    super.key,
  });

  final RestoreStep step;
  final double fraction;
  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final labels = [
      l.restoreStepVerified,
      l.restoreStepRoutines,
      l.restoreStepSessions,
      l.restoreStepBody,
    ];
    final pct = (fraction * 100).round();
    return Scaffold(
      backgroundColor: c.bgBase,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            children: [
              const Spacer(flex: 2),
              TweenAnimationBuilder<double>(
                tween: Tween(end: fraction),
                duration: const Duration(milliseconds: 400),
                builder: (context, v, _) => SizedBox.square(
                  dimension: 230,
                  child: CustomPaint(
                    painter: _Ring(v, c.accent, c.bgRaised),
                    child: Center(child: SqMark(width: 120, color: c.accent)),
                  ),
                ),
              ),
              const SizedBox(height: 36),
              Text(l.restoringTitle.toUpperCase(), style: context.sqType.displayM),
              const SizedBox(height: 10),
              Text(
                l.restoringProgress('$pct', '$done', '$total'),
                style: context.sqType.bodyM.copyWith(fontSize: 13, color: c.textSecondary),
              ),
              const SizedBox(height: 22),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: fraction),
                  duration: const Duration(milliseconds: 400),
                  builder: (_, v, _) => LinearProgressIndicator(
                    value: v,
                    minHeight: 6,
                    color: c.accent,
                    backgroundColor: c.bgRaised,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              for (var i = 0; i < labels.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      SqIcon(
                        i < step.index || fraction >= 1 ? SqIcons.check : SqIcons.temporizador,
                        size: 18,
                        color: i < step.index || fraction >= 1 ? c.accent : c.textMuted,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        labels[i],
                        style: context.sqType.bodyM.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: i < step.index || fraction >= 1 ? c.textPrimary : c.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              const Spacer(),
              Text(
                l.restoringDontClose,
                style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _Ring extends CustomPainter {
  _Ring(this.v, this.fg, this.bg);
  final double v;
  final Color fg;
  final Color bg;

  @override
  void paint(Canvas canvas, Size s) {
    final r = Rect.fromLTWH(6, 6, s.width - 12, s.height - 12);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawArc(r, 0, math.pi * 2, false, p..color = bg)
      ..drawArc(r, -math.pi / 2, math.pi * 2 * v, false, p..color = fg);
  }

  @override
  bool shouldRepaint(_Ring o) => o.v != v || o.fg != fg;
}
