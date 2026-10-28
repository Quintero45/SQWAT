import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/backup_service.dart';
import '../data/csv_import.dart';

/// F17-13 → F17-14 → F17-15 · Importar historial de Strong, Hevy u otro CSV.
class ImportPage extends ConsumerStatefulWidget {
  const ImportPage({super.key});

  @override
  ConsumerState<ImportPage> createState() => _ImportPageState();
}

class _ImportPageState extends ConsumerState<ImportPage> {
  ImportSource _source = ImportSource.strong;
  ImportPreview? _preview;
  ImportResult? _result;
  bool _busy = false;

  Future<void> _pick() async {
    final l = AppLocalizations.of(context);
    unawaited(SqFeedback.cta());
    setState(() => _busy = true);
    try {
      final f = await ref.read(sqFilesProvider).openNamed();
      if (f == null) return;
      final p = await ref.read(csvImporterProvider).preview(f.$1, f.$2);
      if (!mounted) return;
      setState(() {
        _preview = p;
        if (p.detected != ImportSource.csv) _source = p.detected;
      });
    } on Object catch (e) {
      debugPrint('import: $e');
      if (mounted) showSqToast(context, l.importBadFile, kind: SqToastKind.error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _run() async {
    final l = AppLocalizations.of(context);
    unawaited(SqFeedback.cta());
    setState(() => _busy = true);
    try {
      final r = await ref.read(csvImporterProvider).run(_preview!, _source);
      unawaited(SqFeedback.pr());
      if (mounted) setState(() => _result = r);
    } on Object catch (e) {
      debugPrint('import run: $e');
      if (mounted) showSqToast(context, l.importFailed, kind: SqToastKind.error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = _result;
    final p = _preview;
    return PopScope(
      canPop: r != null || p == null,
      onPopInvokedWithResult: (did, _) {
        if (!did && p != null) setState(() => _preview = null);
      },
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        child: r != null
            ? ImportDoneView(key: const Key('import-done'), result: r)
            : p != null
            ? ImportPreviewView(
                key: const Key('import-preview'),
                preview: p,
                busy: _busy,
                onBack: () => setState(() => _preview = null),
                onImport: _run,
              )
            : ImportSourceView(
                key: const Key('import-source'),
                source: _source,
                busy: _busy,
                onSource: (s) {
                  unawaited(SqFeedback.tap());
                  setState(() => _source = s);
                },
                onPick: _pick,
              ),
      ),
    );
  }
}

BoxDecoration _box(BuildContext context, {bool on = false}) => BoxDecoration(
  color: context.sq.bgSurface,
  borderRadius: BorderRadius.circular(16),
  border: Border.all(color: on ? context.sq.accent : context.sq.borderSubtle, width: on ? 2 : 1),
);

/// F17-13 · Elegir origen.
class ImportSourceView extends StatelessWidget {
  const ImportSourceView({
    required this.source,
    required this.onSource,
    required this.onPick,
    super.key,
    this.busy = false,
  });
  final ImportSource source;
  final ValueChanged<ImportSource> onSource;
  final VoidCallback onPick;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    Widget option(int i, ImportSource s, String letter, String title, String sub) {
      final on = s == source;
      return SqStagger(
        index: i,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: SqPressable(
            key: Key('import-${s.name}'),
            onTap: () => onSource(s),
            child: AnimatedContainer(
              duration: SqMotion.tab,
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
              decoration: _box(context, on: on),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: SqMotion.tab,
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: on ? c.accent : c.bgRaised,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      letter,
                      style: context.sqType.title.copyWith(
                        fontSize: 22,
                        color: on ? c.textOnAccent : c.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: context.sqType.bodyL.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 17,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          sub,
                          style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted),
                        ),
                      ],
                    ),
                  ),
                  AnimatedContainer(
                    duration: SqMotion.tab,
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: on ? c.accent : c.borderStrong, width: 2),
                    ),
                    alignment: Alignment.center,
                    child: AnimatedScale(
                      scale: on ? 1 : 0,
                      duration: SqMotion.tab,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(color: c.accent, shape: BoxShape.circle),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final (howTitle, howPath, howHint) = switch (source) {
      ImportSource.strong => (l.importHowStrong, l.importHowStrongPath, l.importHowHint),
      ImportSource.hevy => (l.importHowHevy, l.importHowHevyPath, l.importHowHint),
      ImportSource.csv => (l.importHowCsv, l.importHowCsvPath, l.importHowCsvHint),
    };
    return Scaffold(
      backgroundColor: c.bgBase,
      appBar: SqTopBar(title: l.importTitle, onBack: () => context.pop()),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(SqSpace.screen, 8, SqSpace.screen, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.importHeadline.toUpperCase(), style: context.sqType.displayM),
            const SizedBox(height: 8),
            Text(
              l.importLead,
              style: context.sqType.bodyM.copyWith(fontSize: 14, color: c.textSecondary),
            ),
            const SizedBox(height: 22),
            option(0, ImportSource.strong, 'S', 'Strong', l.importCsvExported),
            option(1, ImportSource.hevy, 'H', 'Hevy', l.importCsvExported),
            option(2, ImportSource.csv, '?', l.importOther, l.importOtherSub),
            const SizedBox(height: 12),
            AnimatedSwitcher(
              duration: SqMotion.tab,
              child: Container(
                key: ValueKey(source),
                padding: const EdgeInsets.all(16),
                decoration: _box(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const SqIcon(SqIcons.info, size: 16, color: SqPalette.moss300),
                        const SizedBox(width: 10),
                        Text(
                          howTitle.toUpperCase(),
                          style: context.sqType.label.copyWith(
                            fontSize: 11,
                            color: SqPalette.moss300,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      howPath,
                      style: context.sqType.bodyM.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: c.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      howHint,
                      style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            SqButton(
              key: const Key('import-pick'),
              label: l.importPick.toUpperCase(),
              icon: SqIcons.archivo,
              loading: busy,
              onPressed: busy ? null : onPick,
            ),
          ],
        ),
      ),
    );
  }
}

String fmtFileSize(int b) => b >= 1024 * 1024
    ? '${(b / 1024 / 1024).toStringAsFixed(1).replaceAll('.', ',')} MB'
    : '${math.max(1, (b / 1024).round())} KB';

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.label, {this.accent = false, this.number, this.center = false});
  final String value;
  final String label;
  final bool accent;
  final double? number;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final style = context.sqType.title.copyWith(
      fontSize: 26,
      color: accent ? c.accent : c.textPrimary,
    );
    return Expanded(
      child: Container(
        height: 80,
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 10),
        decoration: _box(context),
        child: Column(
          crossAxisAlignment: center ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FittedBox(
              child: number == null
                  ? Text(value, style: style)
                  : SqCountUp(value: number!, text: value, style: style),
            ),
            Text(label, style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted)),
          ],
        ),
      ),
    );
  }
}

/// F17-14 · Vista previa.
class ImportPreviewView extends StatelessWidget {
  const ImportPreviewView({
    required this.preview,
    required this.onImport,
    required this.onBack,
    super.key,
    this.busy = false,
  });
  final ImportPreview preview;
  final VoidCallback onImport;
  final VoidCallback onBack;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final p = preview;
    final src = switch (p.detected) {
      ImportSource.strong => 'Strong',
      ImportSource.hevy => 'Hevy',
      ImportSource.csv => l.importOther,
    };
    String field(ImportField f) => switch (f) {
      ImportField.date => l.importColDate,
      ImportField.exercise => l.importColExercise,
      ImportField.weight => l.importColWeight,
      ImportField.reps => l.importColReps,
      ImportField.rpe => l.importColRpe,
      ImportField.setType => l.importColType,
      ImportField.workout => l.importColWorkout,
      ImportField.endDate => l.importColEnd,
    };
    const shown = [
      ImportField.date,
      ImportField.exercise,
      ImportField.weight,
      ImportField.reps,
      ImportField.rpe,
    ];
    final cols = [
      for (final f in shown)
        for (final e in p.columns.entries)
          if (e.value == f) e,
    ];
    return Scaffold(
      backgroundColor: c.bgBase,
      appBar: SqTopBar(title: l.importPreviewTitle, onBack: onBack),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(SqSpace.screen, 4, SqSpace.screen, 12),
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  decoration: _box(context),
                  child: Row(
                    children: [
                      SqIcon(SqIcons.archivo, size: 22, color: c.accent),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.fileName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.sqType.bodyL.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              l.importDetected(src, fmtFileSize(p.bytes)),
                              style: context.sqType.bodyM.copyWith(
                                fontSize: 12,
                                color: c.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _Stat('${p.workouts}', l.importWorkouts, number: p.workouts.toDouble()),
                    const SizedBox(width: 8),
                    _Stat('${p.exercises}', l.importExercises, number: p.exercises.toDouble()),
                    const SizedBox(width: 8),
                    _Stat('${p.since ?? '—'}', l.importSince),
                  ],
                ),
                const SizedBox(height: 20),
                SqSectionLabel(l.importColumns),
                const SizedBox(height: 10),
                for (var i = 0; i < cols.length; i++)
                  SqStagger(
                    index: i,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 6),
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
                      decoration: BoxDecoration(
                        color: c.bgSurface,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: c.borderSubtle),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 5,
                            child: Text(
                              cols[i].key,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.sqType.bodyM.copyWith(
                                fontSize: 13,
                                color: c.textSecondary,
                              ),
                            ),
                          ),
                          Text('→', style: TextStyle(color: c.textMuted)),
                          const SizedBox(width: 18),
                          Expanded(
                            flex: 6,
                            child: Text(
                              field(cols[i].value),
                              style: context.sqType.bodyM.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: c.textPrimary,
                              ),
                            ),
                          ),
                          SqIcon(SqIcons.check, size: 16, color: c.accent),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: _box(context),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l.importExercisesLabel.toUpperCase(),
                              style: context.sqType.label.copyWith(
                                fontSize: 11,
                                color: c.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              l.importLinked(p.linked),
                              key: const Key('import-linked'),
                              style: context.sqType.title.copyWith(fontSize: 17, color: c.accent),
                            ),
                            if (p.unlinked > 0)
                              Text(
                                l.importUnlinked(p.unlinked),
                                style: context.sqType.bodyM.copyWith(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: SqPalette.ember500,
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (p.unlinked > 0)
                        SqButton(
                          key: const Key('import-review'),
                          label: l.importReview,
                          variant: SqButtonVariant.secondary,
                          size: SqButtonSize.s,
                          expand: false,
                          onPressed: () => _review(context, p),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l.importUnlinkedHint,
                  style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(SqSpace.screen, 4, SqSpace.screen, 20),
            child: SqButton(
              key: const Key('import-run'),
              label: l.importRun(p.workouts).toUpperCase(),
              loading: busy,
              onPressed: busy ? null : onImport,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _review(BuildContext context, ImportPreview p) {
    final l = AppLocalizations.of(context);
    final miss = p.mapping.entries.where((e) => e.value == null).map((e) => e.key).toList();
    return showSqSheet<void>(
      context,
      title: l.importUnlinked(miss.length),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.importUnlinkedHint,
            style: context.sqType.bodyM.copyWith(color: context.sq.textMuted),
          ),
          const SizedBox(height: 12),
          for (final n in miss.take(12))
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                '· $n',
                style: context.sqType.bodyM.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
        ],
      ),
    );
  }
}

/// F17-15 · Importado.
class ImportDoneView extends StatelessWidget {
  const ImportDoneView({required this.result, super.key});
  final ImportResult result;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final r = result;
    return Scaffold(
      backgroundColor: c.bgBase,
      body: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _TopPanel(SqPalette.moss900))),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(SqSpace.screen, 0, SqSpace.screen, 20),
              child: Column(
                children: [
                  const Spacer(flex: 3),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: context.reduceMotion ? 1 : 0, end: 1),
                    duration: const Duration(milliseconds: 700),
                    curve: Curves.easeOutBack,
                    builder: (_, v, _) => Transform.scale(
                      scale: 0.6 + 0.4 * v,
                      child: SizedBox.square(
                        dimension: 186,
                        child: CustomPaint(painter: _Check(v.clamp(0, 1), c.accent)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(l.importDoneTitle.toUpperCase(), style: context.sqType.displayL),
                  const SizedBox(height: 6),
                  Text(
                    l.importDoneSub,
                    style: context.sqType.bodyM.copyWith(fontSize: 14, color: c.textSecondary),
                  ),
                  const SizedBox(height: 26),
                  Row(
                    children: [
                      _Stat(
                        '${r.sessions}',
                        l.importWorkouts,
                        number: r.sessions.toDouble(),
                        center: true,
                      ),
                      const SizedBox(width: 8),
                      _Stat(
                        '${r.records}',
                        l.importRecords,
                        accent: true,
                        number: r.records.toDouble(),
                        center: true,
                      ),
                      const SizedBox(width: 8),
                      _Stat(l.importYears(r.years), l.importYearsLabel, center: true),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                    decoration: _box(context),
                    child: Row(
                      children: [
                        const SqIcon(SqIcons.progreso, size: 20, color: SqPalette.moss300),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            l.importDoneNote,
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
                  const Spacer(flex: 2),
                  SqButton(
                    key: const Key('import-see-progress'),
                    label: l.importSeeProgress.toUpperCase(),
                    variant: SqButtonVariant.secondary,
                    onPressed: () => context.go(Routes.progress),
                  ),
                  const SizedBox(height: 10),
                  SqButton(
                    key: const Key('import-finish'),
                    label: l.importFinish.toUpperCase(),
                    onPressed: () => context.pop(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopPanel extends CustomPainter {
  _TopPanel(this.color);
  final Color color;
  @override
  void paint(Canvas canvas, Size s) {
    final path = Path()
      ..lineTo(s.width, 0)
      ..lineTo(s.width, s.height * 0.40)
      ..lineTo(0, s.height * 0.50)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_TopPanel o) => o.color != color;
}

class _Check extends CustomPainter {
  _Check(this.v, this.color);
  final double v;
  final Color color;
  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final r = Rect.fromLTWH(6, 6, s.width - 12, s.height - 12);
    canvas.drawArc(r, -math.pi / 2, math.pi * 2 * v, false, p);
    final a = Offset(s.width * 0.33, s.height * 0.52);
    final b = Offset(s.width * 0.45, s.height * 0.64);
    final e = Offset(s.width * 0.68, s.height * 0.38);
    final t = ((v - 0.4) / 0.6).clamp(0.0, 1.0);
    if (t <= 0) return;
    final path = Path()..moveTo(a.dx, a.dy);
    if (t < 0.4) {
      final k = t / 0.4;
      path.lineTo(a.dx + (b.dx - a.dx) * k, a.dy + (b.dy - a.dy) * k);
    } else {
      final k = (t - 0.4) / 0.6;
      path
        ..lineTo(b.dx, b.dy)
        ..lineTo(b.dx + (e.dx - b.dx) * k, b.dy + (e.dy - b.dy) * k);
    }
    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(_Check o) => o.v != v;
}
