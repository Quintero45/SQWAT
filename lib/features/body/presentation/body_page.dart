import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/utils/clock.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../onboarding/data/profile_repository.dart';
import '../../workout/domain/progression.dart';
import '../data/body_repository.dart';
import '../domain/body_math.dart';
import 'photos_tab.dart';

enum BodyTab { weight, measures, photos }

/// F07: medidas corporales — peso (F07-01), medidas (F07-02) y fotos (F07-03)
/// en una sola pantalla con selector, dentro de la pestaña Progreso.
class BodyPage extends ConsumerStatefulWidget {
  const BodyPage({super.key, this.initial = BodyTab.weight});
  final BodyTab initial;

  @override
  ConsumerState<BodyPage> createState() => _BodyPageState();
}

class _BodyPageState extends ConsumerState<BodyPage> {
  late BodyTab _tab = widget.initial;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final title = switch (_tab) {
      BodyTab.weight => l.weightTitle,
      BodyTab.measures => l.measuresTitle,
      BodyTab.photos => l.photosTitle,
    };
    final body = switch (_tab) {
      BodyTab.weight => const _WeightTab(),
      BodyTab.measures => const _MeasuresTab(),
      BodyTab.photos => const PhotosTab(),
    };
    return Scaffold(
      backgroundColor: c.bgBase,
      floatingActionButton: _tab == BodyTab.measures
          ? null
          : _AddFab(photos: _tab == BodyTab.photos),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(SqSpace.screen, 24, SqSpace.screen, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SqPageHeader(kicker: l.bodyKicker, title: title),
                  const SizedBox(height: 14),
                  SqSegmented<BodyTab>(
                    options: BodyTab.values,
                    selected: _tab,
                    labelOf: (t) => switch (t) {
                      BodyTab.weight => l.tabWeight,
                      BodyTab.measures => l.tabMeasures,
                      BodyTab.photos => l.tabPhotos,
                    },
                    onChanged: (t) => setState(() => _tab = t),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: KeyedSubtree(key: ValueKey(_tab), child: body),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// kg ↔ unidad del perfil (lb si el usuario la eligió en el onboarding).
double _toUnit(double kg, String units) => units == 'lb' ? kg / 0.45359237 : kg;
double _fromUnit(double v, String units) => units == 'lb' ? v * 0.45359237 : v;

String _signed(double v) =>
    '${v > 0
        ? '+'
        : v < 0
        ? '−'
        : ''}${fmtKg(v.abs())}';

class _WeightTab extends ConsumerWidget {
  const _WeightTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final xs = ref.watch(weightsProvider).value;
    final units = ref.watch(profileProvider).value?.units ?? 'kg';
    final now = ref.watch(clockProvider)();
    if (xs == null) return const SizedBox();
    if (xs.isEmpty) {
      return ListView(
        padding: const EdgeInsets.symmetric(horizontal: SqSpace.screen),
        children: [SqEmptyState(art: SqArt.emptyPrs, title: l.noWeightTitle, body: l.noWeightBody)],
      );
    }
    final delta = trendDelta(xs, now);
    final recent = xs.reversed.take(4).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(SqSpace.screen, 0, SqSpace.screen, 96),
      children: [
        SqCard(
          radius: 20,
          padding: const EdgeInsets.fromLTRB(14, 16, 14, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.currentLabel, style: context.sqType.caps.copyWith(color: c.textSecondary)),
              Row(
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: fmtKg(_toUnit(xs.last.kg, units)),
                          style: context.sqType.displayXl.copyWith(fontSize: 60, height: 1.05),
                        ),
                        TextSpan(
                          text: ' $units',
                          style: context.sqType.bodyL.copyWith(color: c.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  if (delta != null)
                    Transform(
                      transform: Matrix4.skewX(-0.2),
                      child: Container(
                        key: const Key('trend-badge'),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1F4A2E),
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Text(
                          l.trend30(_signed(_toUnit(delta, units))),
                          style: context.sqType.caps.copyWith(
                            color: c.accent,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              WeightChart(points: xs, now: now),
            ],
          ),
        ),
        const SizedBox(height: 14),
        for (final (i, p) in recent.indexed)
          Dismissible(
            key: ValueKey('w-${ymd(p.date)}'),
            direction: DismissDirection.endToStart,
            onDismissed: (_) async {
              final repo = ref.read(bodyRepositoryProvider);
              await repo.deleteWeight(p.date);
              if (!context.mounted) return;
              showSqToast(
                context,
                l.weightDeleted,
                kind: SqToastKind.info,
                actionLabel: l.undo,
                onAction: () => unawaited(repo.addWeight(p.date, p.kg)),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: c.bgElevated,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: c.borderSubtle),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      dayOf(p.date) == dayOf(now) ? l.todayWord : l.dayMonth(p.date),
                      style: context.sqType.bodyL.copyWith(color: c.textSecondary),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      '${fmtKg(_toUnit(p.kg, units))} $units',
                      textAlign: TextAlign.center,
                      style: context.sqType.title.copyWith(fontSize: 18),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      i + 1 < recent.length ? _signed(_toUnit(p.kg - recent[i + 1].kg, units)) : '',
                      textAlign: TextAlign.right,
                      style: context.sqType.bodyL.copyWith(
                        color: i + 1 < recent.length && p.kg <= recent[i + 1].kg
                            ? const Color(0xFF4FB884)
                            : c.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// Línea Volt = media móvil de 7 días; puntos tenues = pesajes reales.
/// Eje X por FECHA (no por índice), así los huecos se ven como huecos.
class WeightChart extends StatelessWidget {
  const WeightChart({required this.points, required this.now, super.key, this.height = 150});
  final List<WeighIn> points;
  final DateTime now;
  final double height;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final from = points.first.date;
    final to = dayOf(now).isAfter(points.last.date) ? dayOf(now) : points.last.date;
    final mid = DateTime.fromMillisecondsSinceEpoch(
      (from.millisecondsSinceEpoch + to.millisecondsSinceEpoch) ~/ 2,
    );
    final caps = context.sqType.caps.copyWith(color: c.textMuted, letterSpacing: 0.5);
    return Column(
      children: [
        SizedBox(
          height: height,
          width: double.infinity,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: context.reduceMotion ? Duration.zero : const Duration(milliseconds: 800),
            curve: Curves.easeOutCubic,
            builder: (_, t, _) => CustomPaint(
              painter: _WeightPainter(
                raw: points,
                avg: movingAverage7(points),
                to: to,
                t: t,
                accent: c.accent,
                grid: c.bgRaised,
                dot: c.textMuted,
                ink: c.bgElevated,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Text(l.monthShort(from.month).toUpperCase(), style: caps),
            const Spacer(),
            if (mid.month != from.month) Text(l.monthShort(mid.month).toUpperCase(), style: caps),
            const Spacer(),
            Text(l.todayUpper, style: caps),
          ],
        ),
      ],
    );
  }
}

class _WeightPainter extends CustomPainter {
  _WeightPainter({
    required this.raw,
    required this.avg,
    required this.to,
    required this.t,
    required this.accent,
    required this.grid,
    required this.dot,
    required this.ink,
  });
  final List<WeighIn> raw;
  final List<WeighIn> avg;
  final DateTime to;
  final double t;
  final Color accent;
  final Color grid;
  final Color dot;
  final Color ink;

  @override
  void paint(Canvas canvas, Size s) {
    for (var k = 1; k < 4; k++) {
      canvas.drawRect(Rect.fromLTWH(0, s.height * k / 4, s.width, 1), Paint()..color = grid);
    }
    final all = [...raw.map((p) => p.kg), ...avg.map((p) => p.kg)];
    var mn = all.reduce(math.min);
    var mx = all.reduce(math.max);
    if (mx - mn < 1) {
      mn -= 0.5;
      mx += 0.5;
    }
    final pad = (mx - mn) * 0.12;
    mn -= pad;
    mx += pad;
    final t0 = raw.first.date.millisecondsSinceEpoch.toDouble();
    final span = math.max(1, to.millisecondsSinceEpoch - t0);
    Offset at(WeighIn p) => Offset(
      (p.date.millisecondsSinceEpoch - t0) / span * (s.width - 10) + 2,
      s.height - (p.kg - mn) / (mx - mn) * s.height,
    );
    for (final p in raw) {
      canvas.drawCircle(at(p), 2.2, Paint()..color = dot.withValues(alpha: 0.55 * t));
    }
    final pts = avg.map(at).toList();
    final n = math.max(1, (pts.length * t).ceil());
    final shown = pts.take(n).toList();
    final line = Path()..moveTo(shown.first.dx, shown.first.dy);
    for (final p in shown.skip(1)) {
      line.lineTo(p.dx, p.dy);
    }
    final area = Path.from(line)
      ..lineTo(shown.last.dx, s.height)
      ..lineTo(shown.first.dx, s.height)
      ..close();
    canvas.drawPath(
      area,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [accent.withValues(alpha: 0.22), accent.withValues(alpha: 0.02)],
        ).createShader(Offset.zero & s),
    );
    canvas.drawPath(
      line,
      Paint()
        ..color = accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );
    if (t >= 1) {
      canvas.drawCircle(pts.last, 7, Paint()..color = ink);
      canvas.drawCircle(
        pts.last,
        7,
        Paint()
          ..color = accent
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3,
      );
    }
  }

  @override
  bool shouldRepaint(_WeightPainter o) => o.t != t || o.raw != raw;
}

class _AddFab extends ConsumerWidget {
  const _AddFab({required this.photos});
  final bool photos;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    return SqPressable(
      key: Key(photos ? 'add-photo' : 'add-weight'),
      onTap: () => unawaited(photos ? addProgressPhoto(context, ref) : showLogWeight(context, ref)),
      child: Semantics(
        button: true,
        label: photos ? l.addPhoto : l.logWeight,
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: c.accent,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [BoxShadow(color: c.accent.withValues(alpha: 0.3), blurRadius: 18)],
          ),
          alignment: Alignment.center,
          child: SqIcon(SqIcons.mas, size: 28, color: c.textOnAccent),
        ),
      ),
    );
  }
}

/// Hoja "Tu peso de hoy": parte del último peso; ± de 0,1 con autorrepetición.
Future<void> showLogWeight(BuildContext context, WidgetRef ref) async {
  final l = AppLocalizations.of(context);
  final units = ref.read(profileProvider).value?.units ?? 'kg';
  final last = ref.read(weightsProvider).value?.lastOrNull?.kg;
  final start = last ?? ref.read(profileProvider).value?.bodyweightKg ?? 75;
  var v = (_toUnit(start, units) * 10).round() / 10;
  await showSqSheet<void>(
    context,
    title: l.logWeightTitle,
    child: StatefulBuilder(
      builder: (ctx, set) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SqStepper(
            key: const Key('weight-stepper'),
            label: l.tabWeight.toUpperCase(),
            value: v,
            step: 0.1,
            min: 20,
            max: 400,
            unit: units,
            onChanged: (x) => set(() => v = x),
          ),
          const SizedBox(height: 20),
          SqButton(
            key: const Key('save-weight'),
            label: l.saveBig,
            onPressed: () async {
              await ref
                  .read(bodyRepositoryProvider)
                  .addWeight(ref.read(clockProvider)(), _fromUnit(v, units));
              unawaited(SqFeedback.cta());
              if (ctx.mounted) Navigator.of(ctx).pop();
            },
          ),
        ],
      ),
    ),
  );
}

class _MeasuresTab extends ConsumerWidget {
  const _MeasuresTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final days = ref.watch(measurementsProvider).value ?? const [];
    final latest = <String, double>{};
    final prev = <String, double>{};
    for (final d in days) {
      for (final e in d.cm.entries) {
        if (latest.containsKey(e.key)) prev[e.key] = latest[e.key]!;
        latest[e.key] = e.value;
      }
    }
    final deltas = {
      for (final p in bodyParts)
        if (latest[p] != null && prev[p] != null) p: latest[p]! - prev[p]!,
    };
    final maxD = deltas.values.fold<double>(0, (a, b) => math.max(a, b.abs()));
    return ListView(
      padding: const EdgeInsets.fromLTRB(SqSpace.screen, 0, SqSpace.screen, 24),
      children: [
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.42,
          children: [
            for (final p in bodyParts)
              _MeasureCard(
                part: p,
                cm: latest[p],
                delta: deltas[p],
                fill: maxD == 0 ? 0.15 : math.max(0.15, (deltas[p]?.abs() ?? 0) / maxD),
              ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          days.isEmpty ? l.noMeasures : l.lastMeasure(l.dayMonth(days.last.date)),
          style: context.sqType.bodyM.copyWith(color: c.textMuted),
        ),
        const SizedBox(height: 28),
        SqButton(
          key: const Key('log-measures'),
          label: l.logMeasures,
          icon: SqIcons.mas,
          onPressed: () => unawaited(showLogMeasures(context, ref, latest)),
        ),
      ],
    );
  }
}

class _MeasureCard extends StatelessWidget {
  const _MeasureCard({
    required this.part,
    required this.cm,
    required this.delta,
    required this.fill,
  });
  final String part;
  final double? cm;
  final double? delta;
  final double fill;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final d = delta;
    final col = d == null || d == 0
        ? c.sky
        : d < 0
        ? c.sky
        : c.accent;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 12),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.bodyPart(part), style: context.sqType.caps.copyWith(color: c.textSecondary)),
          const Spacer(),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              cm == null ? '—' : '${fmtKg(cm!)} cm',
              style: context.sqType.displayXl.copyWith(fontSize: 34, height: 1),
            ),
          ),
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: Text(
                  d == null
                      ? ''
                      : '${d > 0
                            ? '+'
                            : d < 0
                            ? '−'
                            : ''}${d.abs().toStringAsFixed(1).replaceAll('.', ',')} cm',
                  style: context.sqType.bodyM.copyWith(
                    fontSize: 12,
                    color: d == null || d == 0
                        ? c.textMuted
                        : (d < 0 ? c.sky : const Color(0xFF4FB884)),
                  ),
                ),
              ),
              if (d != null)
                SizedBox(
                  width: 38,
                  child: SqLinearProgress(value: fill, height: 4, color: col),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Hoja "Medidas de hoy": 6 pasos de 0,5 cm partiendo de la última medida.
Future<void> showLogMeasures(BuildContext context, WidgetRef ref, Map<String, double> last) async {
  final l = AppLocalizations.of(context);
  const defaults = {
    'cintura': 85.0,
    'pecho': 100.0,
    'brazo': 35.0,
    'muslo': 58.0,
    'cadera': 98.0,
    'cuello': 39.0,
  };
  final v = {for (final p in bodyParts) p: last[p] ?? defaults[p]!};
  await showSqSheet<void>(
    context,
    title: l.logMeasuresTitle,
    child: StatefulBuilder(
      builder: (ctx, set) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                spacing: 10,
                children: [
                  for (final p in bodyParts)
                    SqStepper(
                      key: Key('m-$p'),
                      label: l.bodyPart(p),
                      value: v[p]!,
                      step: 0.5,
                      min: 10,
                      max: 250,
                      unit: 'cm',
                      onChanged: (x) => set(() => v[p] = x),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SqButton(
            key: const Key('save-measures'),
            label: l.saveBig,
            onPressed: () async {
              await ref.read(bodyRepositoryProvider).addMeasurements(ref.read(clockProvider)(), v);
              unawaited(SqFeedback.cta());
              if (ctx.mounted) Navigator.of(ctx).pop();
            },
          ),
        ],
      ),
    ),
  );
}
