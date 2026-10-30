import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../help/presentation/help_sheet.dart';
import '../../onboarding/data/profile_repository.dart';
import '../../workout/data/workout_repository.dart';
import '../../workout/domain/progression.dart';
import '../application/pending_warmup.dart';
import '../data/tools_repository.dart';
import '../domain/tools_math.dart';
import 'plate_widgets.dart';

/// F12-01 · Herramientas.
class ToolsPage extends ConsumerWidget {
  const ToolsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final last = ref.watch(lastCalcProvider).value;
    final tiles = [
      (SqIcons.trofeo, l.toolOneRm, l.toolOneRmHint, Routes.toolOneRm),
      (SqIcons.mancuerna, l.toolPlates, l.toolPlatesHint, Routes.toolPlates()),
      (SqIcons.energia, l.toolWarmup, l.toolWarmupHint, Routes.toolWarmup()),
      (SqIcons.temporizador, l.toolRest, l.toolRestHint, Routes.toolRest),
    ];
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(SqSpace.screen, 24, SqSpace.screen, 24),
          children: [
            SqPageHeader(kicker: l.toolsKicker, title: l.toolsTitle),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.92,
              children: [
                for (final (i, t) in tiles.indexed)
                  SqStagger(
                    index: i,
                    child: _ToolTile(
                      key: Key('tool-$i'),
                      icon: t.$1,
                      title: t.$2,
                      hint: t.$3,
                      highlight: i == 0,
                      onTap: () => context.push(t.$4),
                    ),
                  ),
              ],
            ),
            if (last != null) ...[
              const SizedBox(height: 22),
              SqSectionLabel(l.toolsLast),
              const SizedBox(height: 8),
              SqCard(
                onTap: () => context.push(Routes.toolOneRm),
                child: Text(
                  '${last.exercise == null ? '' : '${last.exercise} '}'
                  '${l.toolsLastOneRm('${fmtKg(last.kg)} × ${last.reps}', last.oneRm.round())}',
                  style: context.sqType.bodyM.copyWith(color: c.textPrimary),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ToolTile extends StatelessWidget {
  const _ToolTile({
    required this.icon,
    required this.title,
    required this.hint,
    required this.onTap,
    this.highlight = false,
    super.key,
  });

  final String icon;
  final String title;
  final String hint;
  final bool highlight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final fg = highlight ? c.textOnAccent : c.textPrimary;
    return Material(
      color: highlight ? c.accent : c.bgElevated,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          unawaited(SqFeedback.tap());
          onTap();
        },
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: highlight ? null : Border.all(color: c.borderSubtle),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: highlight ? c.textOnAccent : c.bgRaised,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: SqIcon(icon, size: 20, color: c.accent),
              ),
              const Spacer(),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  title.toUpperCase(),
                  maxLines: 1,
                  style: context.sqType.displayM.copyWith(fontSize: 24, color: fg),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                hint,
                maxLines: 2,
                style: context.sqType.bodyM.copyWith(
                  fontSize: 12,
                  color: highlight ? fg : c.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Esqueleto común de las calculadoras: barra superior con ← y título centrado.
class _ToolScaffold extends StatelessWidget {
  const _ToolScaffold({required this.title, required this.children, this.bottom, this.help});

  final String title;
  final HelpTopic? help;
  final List<Widget> children;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: SqTopBar(
      title: title,
      onBack: () => context.pop(),
      actions: [if (help != null) HelpButton(help!)],
    ),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(SqSpace.screen, 4, SqSpace.screen, 24),
      children: children,
    ),
    bottomNavigationBar: bottom == null
        ? null
        : SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(SqSpace.screen, 8, SqSpace.screen, 12),
              child: bottom,
            ),
          ),
  );
}

/// F12-02 · Calculadora 1RM.
class OneRmPage extends ConsumerStatefulWidget {
  const OneRmPage({super.key});

  @override
  ConsumerState<OneRmPage> createState() => _OneRmPageState();
}

class _OneRmPageState extends ConsumerState<OneRmPage> {
  double _kg = 100;
  int _reps = 5;
  OneRmFormula _f = OneRmFormula.epley;
  String? _exercise;
  Timer? _save;
  late final ToolsRepository _repo = ref.read(toolsRepositoryProvider);

  @override
  void initState() {
    super.initState();
    unawaited(
      _repo.lastCalc().then((c) {
        if (c != null && mounted) {
          setState(() {
            _kg = c.kg;
            _reps = c.reps;
            _exercise = c.exercise;
          });
        }
      }),
    );
  }

  @override
  void dispose() {
    _save?.cancel();
    super.dispose();
  }

  double get _rm => OneRm.estimate(_kg, _reps, f: _f);

  void _changed(VoidCallback f) {
    setState(f);
    _save?.cancel();
    _save = Timer(const Duration(milliseconds: 500), () {
      unawaited(
        _repo.saveLastCalc(LastCalc(kg: _kg, reps: _reps, oneRm: _rm, exercise: _exercise)),
      );
    });
  }

  Future<void> _use() async {
    final l = AppLocalizations.of(context);
    final list = await _repo.routineExercises();
    if (!mounted) return;
    final pick = await showSqSheet<RoutineExerciseRef>(
      context,
      title: l.oneRmUseTitle,
      child: list.isEmpty
          ? Padding(padding: const EdgeInsets.all(8), child: Text(l.oneRmUseEmpty))
          : ConstrainedBox(
              constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.6),
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final r in list)
                    SqSettingRow(
                      icon: SqIcons.mancuerna,
                      label: r.exerciseName,
                      value: r.routineName,
                      onTap: () => Navigator.pop(context, r),
                    ),
                ],
              ),
            ),
    );
    if (pick == null) return;
    // El peso de la fila de porcentajes para las reps de esa rutina.
    final pct = OneRm.table[OneRm.rowFor(pick.reps)].$1;
    final kg = Progression.roundKg(_rm * pct / 100);
    await _repo.setRoutineWeight(pick.id, kg);
    _exercise = pick.exerciseName;
    _changed(() {});
    unawaited(SqFeedback.cta());
    if (mounted) showSqToast(context, l.oneRmUsed(pick.exerciseName, fmtKg(kg)));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final hi = OneRm.rowFor(_reps);
    final rm = _rm;
    return _ToolScaffold(
      title: l.oneRmTitle,
      help: HelpTopic.oneRm,
      bottom: SqButton(
        key: const Key('onerm-use'),
        label: l.oneRmUse,
        variant: SqButtonVariant.secondary,
        onPressed: _use,
      ),
      children: [
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: SqStepper(
                key: const Key('onerm-kg'),
                dense: true,
                label: l.kgUnit,
                unit: l.kgUnit,
                value: _kg,
                step: 2.5,
                max: 500,
                onChanged: (v) => _changed(() => _kg = v),
              ),
            ),
            Expanded(
              child: SqStepper(
                key: const Key('onerm-reps'),
                dense: true,
                label: l.repsUnit,
                unit: l.repsUnit,
                value: _reps.toDouble(),
                min: 1,
                max: 20,
                onChanged: (v) => _changed(() => _reps = v.round()),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
          decoration: BoxDecoration(color: c.accent, borderRadius: BorderRadius.circular(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l.oneRmEstimated,
                      style: context.sqType.kicker.copyWith(color: c.textOnAccent),
                    ),
                  ),
                  GestureDetector(
                    key: const Key('onerm-formula'),
                    onTap: () => _changed(
                      () =>
                          _f = _f == OneRmFormula.epley ? OneRmFormula.brzycki : OneRmFormula.epley,
                    ),
                    child: Text(
                      _f == OneRmFormula.epley ? l.oneRmEpley : l.oneRmBrzycki,
                      style: context.sqType.bodyM.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: c.textOnAccent,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  SqCountUp(
                    value: rm.roundToDouble(),
                    text: '${rm.round()}',
                    style: context.sqType.displayXl.copyWith(color: c.textOnAccent, height: 1),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    l.kgUnit,
                    style: context.sqType.displayM.copyWith(fontSize: 22, color: c.textOnAccent),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SqSectionLabel(l.oneRmPercents),
        const SizedBox(height: 8),
        for (final (i, (pct, min, max)) in OneRm.table.indexed) ...[
          AnimatedContainer(
            key: Key('onerm-row-$pct'),
            duration: SqMotion.tab,
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: i == hi ? SqPalette.moss900 : c.bgElevated,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: i == hi ? c.accent : c.borderSubtle),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 56,
                  child: Text(
                    '$pct%',
                    style: context.sqType.displayM.copyWith(fontSize: 18, color: c.accent),
                  ),
                ),
                Expanded(
                  child: Text(
                    '${fmtKg(OneRm.half(rm * pct / 100))} kg',
                    textAlign: TextAlign.center,
                    style: context.sqType.displayM.copyWith(fontSize: 18),
                  ),
                ),
                SizedBox(
                  width: 80,
                  child: Text(
                    min == max ? l.oneRmReps(min) : l.oneRmRepsRange(min, max),
                    textAlign: TextAlign.right,
                    style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textSecondary),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
        ],
      ],
    );
  }
}

/// F12-03 · Calculadora de discos.
class PlatesPage extends ConsumerStatefulWidget {
  const PlatesPage({super.key, this.initialKg});

  final double? initialKg;

  @override
  ConsumerState<PlatesPage> createState() => _PlatesPageState();
}

class _PlatesPageState extends ConsumerState<PlatesPage> {
  late double _kg = widget.initialKg ?? 100;
  double? _bar;

  Future<void> _editKg() async {
    final l = AppLocalizations.of(context);
    var v = _kg;
    final ok = await showSqSheet<bool>(
      context,
      title: l.platesTarget,
      child: StatefulBuilder(
        builder: (ctx, set) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SqStepper(
              label: l.platesTarget,
              unit: l.kgUnit,
              value: v,
              step: 2.5,
              max: 500,
              onChanged: (x) => set(() => v = x),
            ),
            const SizedBox(height: 16),
            SqButton(label: l.done, onPressed: () => Navigator.pop(ctx, true)),
          ],
        ),
      ),
    );
    if (ok ?? false) setState(() => _kg = v);
  }

  Future<void> _editStock(List<PlateStock> stock) async {
    final l = AppLocalizations.of(context);
    final repo = ref.read(toolsRepositoryProvider);
    await showSqSheet<void>(
      context,
      title: l.platesEditTitle,
      child: _StockEditor(
        initial: stock,
        onChanged: (s) => unawaited(repo.savePlates(PlateStock.toJson(s))),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final st = ref.watch(settingsProvider).value;
    final stock = st == null ? const <PlateStock>[] : PlateStock.fromJson(st.platesJson);
    final bar = _bar ?? st?.barKg ?? 20;
    final r = Plates.solve(_kg, bar, stock);
    return _ToolScaffold(
      title: l.platesTitle,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: GestureDetector(
                key: const Key('plates-kg'),
                onTap: _editKg,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          fmtKg(_kg),
                          style: context.sqType.displayXl.copyWith(height: 1),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(l.kgUnit, style: context.sqType.displayM.copyWith(fontSize: 22)),
                  ],
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.platesBar, style: context.sqType.kicker.copyWith(color: c.textSecondary)),
                const SizedBox(height: 6),
                SqSegmented<double>(
                  width: 168,
                  options: const [20, 15, 10],
                  selected: bar,
                  labelOf: (b) => b == 20 ? '20 kg' : fmtKg(b),
                  onChanged: (b) {
                    unawaited(SqFeedback.tap());
                    setState(() => _bar = b);
                    unawaited(ref.read(toolsRepositoryProvider).saveBar(b));
                  },
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),
        PlateBar(perSide: r.perSide),
        if (!r.exact) ...[
          const SizedBox(height: 6),
          Text(
            l.platesNotExact(fmtKg(r.loaded)),
            textAlign: TextAlign.center,
            style: context.sqType.bodyM.copyWith(color: c.ember),
          ),
        ],
        const SizedBox(height: 24),
        SqSectionLabel(l.platesPerSide),
        const SizedBox(height: 8),
        if (r.perSide.isEmpty)
          Text(l.platesOnlyBar, style: context.sqType.bodyM.copyWith(color: c.textSecondary))
        else
          PlateChips(perSide: r.perSide),
        const SizedBox(height: 20),
        SqSectionLabel(l.platesQuick),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final q in const [60.0, 80.0, 100.0, 120.0, 140.0])
              SqChip(
                key: Key('quick-${q.round()}'),
                label: fmtKg(q),
                selected: _kg == q,
                onTap: () {
                  unawaited(SqFeedback.tap());
                  setState(() => _kg = q);
                },
              ),
          ],
        ),
        const SizedBox(height: 18),
        GestureDetector(
          key: const Key('plates-stock'),
          onTap: () => _editStock(stock),
          child: Text(
            l.platesAvailable(
              [
                for (final p in stock)
                  if (p.perSide > 0) fmtPlate(p.kg),
              ].join(' · '),
            ),
            style: context.sqType.bodyM.copyWith(
              fontSize: 12,
              color: c.textMuted,
              decoration: TextDecoration.underline,
              decorationColor: c.textMuted,
            ),
          ),
        ),
      ],
    );
  }
}

/// Inventario de discos: por cada peso, cuántos hay por lado (0 = no hay).
class _StockEditor extends StatefulWidget {
  const _StockEditor({required this.initial, required this.onChanged});

  final List<PlateStock> initial;
  final ValueChanged<List<PlateStock>> onChanged;

  @override
  State<_StockEditor> createState() => _StockEditorState();
}

class _StockEditorState extends State<_StockEditor> {
  late final List<PlateStock> _s = [...widget.initial];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.platesEditHint, style: context.sqType.bodyM.copyWith(color: c.textSecondary)),
        const SizedBox(height: 12),
        for (final (i, p) in _s.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(color: plateColor(p.kg), shape: BoxShape.circle),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '${fmtPlate(p.kg)} kg',
                    style: context.sqType.title.copyWith(fontSize: 18),
                  ),
                ),
                SqMiniStepper(
                  label: '${fmtPlate(p.kg)} kg',
                  value: p.perSide,
                  min: 0,
                  max: 12,
                  onChanged: (n) {
                    setState(() => _s[i] = PlateStock(p.kg, n));
                    widget.onChanged(_s);
                  },
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// F12-04 · Calentamiento.
class WarmupPage extends ConsumerStatefulWidget {
  const WarmupPage({super.key, this.exerciseId, this.kg, this.reps, this.sets, this.sessionId});

  final String? exerciseId;
  final double? kg;
  final int? reps;
  final int? sets;

  /// Si viene del logger: al añadir, vuelve a él.
  final String? sessionId;

  @override
  ConsumerState<WarmupPage> createState() => _WarmupPageState();
}

class _WarmupPageState extends ConsumerState<WarmupPage> {
  WarmupScheme _scheme = WarmupScheme.standard;
  String? _exerciseId;
  String _name = '';
  double _kg = 100;
  int _reps = 5;
  int _sets = 3;
  String? _session;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    unawaited(_init());
  }

  Future<void> _init() async {
    final tools = ref.read(toolsRepositoryProvider);
    final wr = ref.read(workoutRepositoryProvider);
    _session = widget.sessionId ?? (await wr.activeSession())?.id;
    _exerciseId = widget.exerciseId;
    if (widget.kg != null) {
      _kg = widget.kg!;
      _reps = widget.reps ?? _reps;
      _sets = widget.sets ?? _sets;
    } else if (_session != null) {
      // Primer ejercicio pendiente del entreno activo con peso.
      final plan = await wr.plan(_session!);
      final logged = await wr.watchSets(_session!).first;
      for (final p in plan) {
        final done = logged.where((l) => l.exerciseId == p.exerciseId).length;
        if (done < p.sets && (p.kg ?? 0) > 0) {
          _exerciseId = p.exerciseId;
          _kg = p.kg!;
          _reps = p.reps;
          _sets = p.sets;
          break;
        }
      }
    }
    _exerciseId ??= 'squat_back';
    _name = await tools.exerciseName(_exerciseId!);
    if (mounted) setState(() => _ready = true);
  }

  Future<void> _editKg() async {
    final l = AppLocalizations.of(context);
    var v = _kg;
    final ok = await showSqSheet<bool>(
      context,
      title: l.warmupTarget,
      child: StatefulBuilder(
        builder: (ctx, set) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SqStepper(
              label: l.warmupTarget,
              unit: l.kgUnit,
              value: v,
              step: 2.5,
              max: 500,
              onChanged: (x) => set(() => v = x),
            ),
            const SizedBox(height: 16),
            SqButton(label: l.done, onPressed: () => Navigator.pop(ctx, true)),
          ],
        ),
      ),
    );
    if (ok ?? false) setState(() => _kg = v);
  }

  Future<void> _add(List<WarmupSet> sets) async {
    final l = AppLocalizations.of(context);
    final s = _session;
    if (s == null) return;
    ref
        .read(pendingWarmupProvider.notifier)
        .put(PendingWarmup(sessionId: s, exerciseId: _exerciseId!, sets: sets));
    unawaited(SqFeedback.cta());
    showSqToast(context, l.warmupAdded(sets.length));
    if (widget.sessionId != null) {
      context.pop();
    } else {
      await context.push(Routes.workout(s));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final bar = ref.watch(settingsProvider).value?.barKg ?? 20;
    if (!_ready) return _ToolScaffold(title: l.warmupTitle, children: const []);
    final sets = Warmup.build(_kg, bar, _scheme);
    return _ToolScaffold(
      title: l.warmupTitle,
      bottom: SqButton(
        key: const Key('warmup-add'),
        label: _session == null ? l.warmupNoSession : l.warmupAdd,
        onPressed: _session == null ? null : () => _add(sets),
      ),
      children: [
        Text(l.warmupTarget, style: context.sqType.kicker.copyWith(color: c.textSecondary)),
        const SizedBox(height: 4),
        GestureDetector(
          key: const Key('warmup-target'),
          onTap: _editKg,
          child: Text(
            '${_name.toUpperCase()} · ${fmtKg(_kg)} KG',
            style: context.sqType.displayM.copyWith(fontSize: 24),
          ),
        ),
        const SizedBox(height: 14),
        for (final (i, s) in sets.indexed) ...[
          SqStagger(
            index: i,
            child: _WarmupRow(
              key: Key('warmup-$i'),
              label: i == 0 ? l.warmupBarLetter : '$i',
              text: '${fmtKg(s.kg)} kg × ${s.reps}',
              pct: _kg <= 0 ? 0 : s.kg / _kg,
            ),
          ),
          const SizedBox(height: 8),
        ],
        Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(color: c.accent, borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.warmupWork,
                      style: context.sqType.kicker.copyWith(fontSize: 10, color: c.textOnAccent),
                    ),
                    Text(
                      '${fmtKg(_kg)} kg × $_reps',
                      style: context.sqType.displayM.copyWith(fontSize: 18, color: c.textOnAccent),
                    ),
                  ],
                ),
              ),
              Text(
                l.warmupSets(_sets),
                style: context.sqType.bodyM.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: c.textOnAccent,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(l.warmupScheme, style: context.sqType.kicker.copyWith(color: c.textSecondary)),
        const SizedBox(height: 8),
        SqSegmented<WarmupScheme>(
          options: WarmupScheme.values,
          selected: _scheme,
          labelOf: (s) => switch (s) {
            WarmupScheme.short => l.warmupShort,
            WarmupScheme.standard => l.warmupStandard,
            WarmupScheme.long => l.warmupLong,
          },
          onChanged: (s) {
            unawaited(SqFeedback.tap());
            setState(() => _scheme = s);
          },
        ),
      ],
    );
  }
}

class _WarmupRow extends StatelessWidget {
  const _WarmupRow({required this.label, required this.text, required this.pct, super.key});

  final String label;
  final String text;
  final double pct;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: c.borderSubtle),
      ),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: SqPalette.moss900,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Text(label, style: context.sqType.title.copyWith(fontSize: 13, color: c.accent)),
          ),
          const SizedBox(width: 14),
          Expanded(child: Text(text, style: context.sqType.displayM.copyWith(fontSize: 18))),
          SizedBox(
            width: 64,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${(pct * 100).round()}%',
                  style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textSecondary),
                ),
                const SizedBox(height: 6),
                SqLinearProgress(value: pct.clamp(0, 1), color: SqPalette.moss300),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// DESCANSO · temporizador libre (no tiene pantalla propia en Figma).
class RestToolPage extends StatefulWidget {
  const RestToolPage({super.key});

  @override
  State<RestToolPage> createState() => _RestToolPageState();
}

class _RestToolPageState extends State<RestToolPage> {
  int _total = 90;
  int _left = 90;
  Timer? _t;

  bool get _running => _t != null;

  void _start() {
    unawaited(SqFeedback.cta());
    if (_left <= 0) _left = _total;
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _left--);
      if (_left <= 0) {
        _stop();
        unawaited(SqFeedback.restDone());
      }
    });
    setState(() {});
  }

  void _stop() {
    _t?.cancel();
    _t = null;
    if (mounted) setState(() {});
  }

  void _set(int s) {
    unawaited(SqFeedback.tap());
    setState(() {
      _total = s.clamp(5, 900);
      _left = _total;
    });
  }

  void _shift(int d) {
    unawaited(SqFeedback.tap());
    setState(() {
      _left = (_left + d).clamp(0, 900);
      if (_left > _total) _total = _left;
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final mm = (_left ~/ 60).toString();
    final ss = (_left % 60).toString().padLeft(2, '0');
    return _ToolScaffold(
      title: l.restToolTitle,
      bottom: SqButton(
        key: const Key('rest-start'),
        label: _running
            ? l.restToolPause
            : (_left < _total && _left > 0 ? l.restToolResume : l.restToolStart),
        icon: _running ? SqIcons.pausa : SqIcons.reproducir,
        onPressed: _running ? _stop : _start,
      ),
      children: [
        const SizedBox(height: 16),
        Center(
          child: SqRing(
            progress: _total == 0 ? 0 : _left / _total,
            size: 240,
            stroke: 16,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('$mm:$ss', style: context.sqType.displayXl.copyWith(height: 1)),
                if (_left == 0)
                  Text(l.restToolDone, style: context.sqType.bodyM.copyWith(color: c.accent)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          spacing: 10,
          children: [
            Expanded(
              child: SqButton(
                label: l.minus15,
                size: SqButtonSize.m,
                variant: SqButtonVariant.secondary,
                onPressed: () => _shift(-15),
              ),
            ),
            Expanded(
              child: SqButton(
                label: l.plus15,
                size: SqButtonSize.m,
                variant: SqButtonVariant.secondary,
                onPressed: () => _shift(15),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final s in const [60, 90, 120, 180, 240])
              SqChip(
                label: s < 120 ? l.restPill(s) : l.restPillMin(s ~/ 60),
                selected: _total == s,
                onTap: () => _set(s),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Center(
          child: TextButton(
            onPressed: () {
              _stop();
              _set(_total);
            },
            child: Text(l.restToolReset, style: TextStyle(color: c.textMuted)),
          ),
        ),
      ],
    );
  }
}
