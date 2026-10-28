import 'dart:async';
import 'dart:math' as math;

import 'package:drift/drift.dart' show Variable;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../onboarding/data/profile_repository.dart';
import '../../tools/domain/tools_math.dart';
import '../../tools/presentation/plate_widgets.dart';
import '../../workout/application/rest_timer.dart';
import '../../workout/application/workout_controller.dart';
import '../../workout/domain/progression.dart';
import '../application/gym_settings.dart';

/// ¿El ejercicio usa barra olímpica? (solo entonces sugerimos discos).
final usesBarbellProvider = FutureProvider.autoDispose.family<bool, String>((ref, id) async {
  final db = ref.read(databaseProvider);
  final row = await db
      .customSelect(
        'SELECT equipment_json j FROM exercises WHERE id = ?',
        variables: [Variable(id)],
      )
      .getSingleOrNull();
  final j = row?.read<String>('j') ?? '';
  return j.contains('"barra"');
});

/// Modo gimnasio (F13-01/02/03/05/06): botones enormes, pantalla encendida,
/// bloqueo táctil y zurdo. Usa el MISMO controlador que el logger.
class GymPage extends ConsumerStatefulWidget {
  const GymPage({required this.sessionId, super.key});

  final String sessionId;

  @override
  ConsumerState<GymPage> createState() => _GymPageState();
}

class _GymPageState extends ConsumerState<GymPage> {
  bool _locked = false;
  bool? _prevHaptics;
  (String, int)? _lastDone;
  int _lastBeep = -1;

  WorkoutController get _ctl => ref.read(workoutControllerProvider(widget.sessionId).notifier);

  @override
  void initState() {
    super.initState();
    _prevHaptics = SqFeedback.hapticsOn;
    ref.listenManual(gymSettingsProvider, (_, next) {
      final g = next.value;
      if (g == null) return;
      unawaited(ScreenAwake.set(on: g.screenOn));
      SqFeedback.hapticsOn = (_prevHaptics ?? true) && g.vibration;
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    unawaited(ScreenAwake.set(on: false));
    if (_prevHaptics != null) SqFeedback.hapticsOn = _prevHaptics!;
    super.dispose();
  }

  GymSettings get _g => ref.read(gymSettingsProvider).value ?? const GymSettings();

  Future<void> _done(WorkoutState s) async {
    final ex = s.exercise!;
    if (s.allDone) {
      context.pop();
      return;
    }
    if (ex.complete) {
      _ctl.select(s.exercises.indexWhere((e) => !e.complete));
      return;
    }
    _lastDone = (ex.plan.name, ex.activeSlot + 1);
    await _ctl.completeActive();
    // En el gimnasio no preguntamos RIR: menos toques.
    await _ctl.setRir(null);
    if (mounted && _g.autoLock) setState(() => _locked = true);
  }

  Future<void> _settings() async {
    await showSqSheet<void>(context, child: const _GymSettingsSheet());
  }

  Future<void> _plates(double kg, double bar, PlateResult r) async {
    final l = AppLocalizations.of(context);
    await showSqSheet<void>(
      context,
      child: Column(
        key: const Key('gym-plates-sheet'),
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(l.gymPlatesTitle, style: context.sqType.title)),
              Text(
                l.gymPlatesMeta(fmtKg(kg), fmtKg(bar)),
                style: context.sqType.caps.copyWith(color: context.sq.accent),
              ),
            ],
          ),
          const SizedBox(height: 16),
          PlateBar(perSide: r.perSide),
          const SizedBox(height: 16),
          PlateChips(perSide: r.perSide),
          const SizedBox(height: 16),
          Text(
            l.gymPlatesFoot,
            textAlign: TextAlign.center,
            style: context.sqType.bodyM.copyWith(fontSize: 12, color: context.sq.textMuted),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(workoutControllerProvider(widget.sessionId));
    final rest = ref.watch(restTimerProvider);
    final g = ref.watch(gymSettingsProvider).value ?? const GymSettings();
    ref.listen(restTimerProvider, (_, r) {
      if (r == null || !g.sound) return;
      final left = r.remainingSec;
      if (left >= 1 && left <= 3 && left != _lastBeep) {
        _lastBeep = left;
        unawaited(SqFeedback.countdown());
      }
      if (left > 3) _lastBeep = -1;
    });
    final c = context.sq;
    Widget body;
    if (s == null || s.exercise == null) {
      body = const Center(child: CircularProgressIndicator());
    } else if (rest != null) {
      body = _RestView(state: s, rest: rest, lastDone: _lastDone);
    } else {
      body = _SetView(
        state: s,
        left: g.leftHanded,
        onDone: () => _done(s),
        onLock: () {
          unawaited(SqFeedback.tap());
          setState(() => _locked = true);
        },
        onSettings: _settings,
        onPlates: _plates,
        onNext: _ctl.select,
        onKg: (d) {
          final i = s.exercise!.activeSlot;
          if (i < 0) return;
          unawaited(SqFeedback.tap());
          final kg = math.max(0, s.exercise!.slots[i].kg + d).toDouble();
          _ctl.setKg(s.current, i, kg);
        },
        onReps: (d) {
          final i = s.exercise!.activeSlot;
          if (i < 0) return;
          unawaited(SqFeedback.tap());
          _ctl.setReps(s.current, i, math.max(1, s.exercise!.slots[i].reps + d));
        },
      );
    }
    return PopScope(
      canPop: !_locked,
      child: Scaffold(
        backgroundColor: c.bgBase,
        body: Stack(
          children: [
            Positioned.fill(
              child: AnimatedSwitcher(
                duration: context.reduceMotion ? Duration.zero : const Duration(milliseconds: 280),
                child: KeyedSubtree(key: ValueKey(rest != null), child: body),
              ),
            ),
            if (_locked)
              Positioned.fill(
                child: _LockOverlay(
                  onUnlock: () {
                    unawaited(SqFeedback.cta());
                    setState(() => _locked = false);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SetView extends ConsumerWidget {
  const _SetView({
    required this.state,
    required this.left,
    required this.onDone,
    required this.onLock,
    required this.onSettings,
    required this.onPlates,
    required this.onNext,
    required this.onKg,
    required this.onReps,
  });

  final WorkoutState state;
  final bool left;
  final VoidCallback onDone;
  final VoidCallback onLock;
  final VoidCallback onSettings;
  final void Function(double kg, double bar, PlateResult r) onPlates;
  final ValueChanged<int> onNext;
  final ValueChanged<double> onKg;
  final ValueChanged<int> onReps;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final t = context.sqType;
    final ex = state.exercise!;
    final active = ex.activeSlot;
    final slot = ex.slots.isEmpty ? null : ex.slots[active < 0 ? ex.slots.length - 1 : active];
    final settings = ref.watch(settingsProvider).value;
    final bar = settings?.barKg ?? 20;
    final barbell = ref.watch(usesBarbellProvider(ex.plan.exerciseId)).value ?? false;
    final plates = slot != null && barbell && slot.kg > bar
        ? Plates.solve(slot.kg, bar, PlateStock.fromJson(settings!.platesJson))
        : null;
    final prev = [
      for (final x in ex.slots)
        if (x.previous != null) '${fmtKg(x.previous!.kg)} × ${x.previous!.reps}',
    ];
    final nextIdx = () {
      for (var k = 1; k <= state.exercises.length; k++) {
        final i = (state.current + k) % state.exercises.length;
        if (i != state.current && !state.exercises[i].complete) return i;
      }
      return -1;
    }();
    final next = nextIdx < 0 ? null : state.exercises[nextIdx];
    final label = state.allDone
        ? l.gymFinish
        : ex.complete
        ? l.gymNext
        : l.gymDone;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 18),
                      Text(
                        l.gymSetOf(
                          math.min(active < 0 ? ex.slots.length : active + 1, ex.slots.length),
                          ex.slots.length,
                        ),
                        style: t.kicker.copyWith(color: c.accent),
                      ),
                      const SizedBox(height: 4),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(ex.plan.name.toUpperCase(), style: t.displayM),
                      ),
                    ],
                  ),
                ),
                _Pill(onLock: onLock, onSettings: onSettings),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              spacing: 6,
              children: [
                for (var i = 0; i < ex.slots.length; i++)
                  Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      height: 6,
                      decoration: BoxDecoration(
                        color: ex.slots[i].done || i == active ? c.accent : c.bgRaised,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            _BigRow(
              keyPrefix: 'gym-kg',
              left: left,
              value: slot == null ? '—' : fmtKg(slot.kg),
              unit: l.kgUnit.toUpperCase(),
              onMinus: () => onKg(-2.5),
              onPlus: () => onKg(2.5),
            ),
            const SizedBox(height: 20),
            _BigRow(
              keyPrefix: 'gym-reps',
              left: left,
              value: slot == null ? '—' : '${slot.reps}',
              unit: l.repsUnit.toUpperCase(),
              onMinus: () => onReps(-1),
              onPlus: () => onReps(1),
            ),
            const SizedBox(height: 20),
            if (plates != null)
              _PlatesCard(r: plates, onTap: () => onPlates(slot!.kg, bar, plates))
            else
              const SizedBox(height: 52),
            const SizedBox(height: 14),
            Text(
              prev.isEmpty ? ' ' : l.gymPrev(prev.join(' · ')),
              textAlign: TextAlign.center,
              style: t.bodyM.copyWith(fontSize: 13, color: c.textMuted),
            ),
            const Spacer(),
            _DoneButton(label: label, onTap: onDone),
            const SizedBox(height: 18),
            if (next != null)
              _NextCard(
                title: l.gymNextLine(
                  next.plan.name.toUpperCase(),
                  next.slots.length,
                  next.plan.reps,
                ),
                onTap: () => onNext(nextIdx),
              )
            else
              const SizedBox(height: 64),
            const SizedBox(height: 14),
            Text(
              left ? l.gymLeftHand : l.gymRightHand,
              textAlign: TextAlign.center,
              style: t.bodyM.copyWith(fontSize: 12, color: c.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.onLock, required this.onSettings});

  final VoidCallback onLock;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    Widget b(String key, String icon, String tip, VoidCallback f, Color color) => Semantics(
      button: true,
      label: tip,
      child: InkResponse(
        key: Key(key),
        onTap: f,
        radius: 24,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: SqIcon(icon, size: 20, color: color),
        ),
      ),
    );
    return Container(
      decoration: BoxDecoration(
        color: c.bgSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: c.borderSubtle),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          b('gym-lock', SqIcons.candado, l.gymLock, onLock, c.textSecondary),
          b('gym-settings', SqIcons.sol, l.gymSettings, onSettings, c.accent),
        ],
      ),
    );
  }
}

class _BigRow extends StatelessWidget {
  const _BigRow({
    required this.keyPrefix,
    required this.left,
    required this.value,
    required this.unit,
    required this.onMinus,
    required this.onPlus,
  });

  final String keyPrefix;
  final bool left;
  final String value;
  final String unit;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    Widget btn(bool plus) => SizedBox(
      width: 110,
      height: 110,
      child: Material(
        color: plus ? c.accent : c.bgElevated,
        borderRadius: BorderRadius.circular(28),
        child: InkWell(
          key: Key('$keyPrefix-${plus ? 'plus' : 'minus'}'),
          borderRadius: BorderRadius.circular(28),
          onTap: plus ? onPlus : onMinus,
          child: Center(
            child: SqIcon(
              plus ? SqIcons.mas : SqIcons.menos,
              size: 40,
              color: plus ? c.textOnAccent : c.textPrimary,
            ),
          ),
        ),
      ),
    );
    final center = Expanded(
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              key: Key('$keyPrefix-value'),
              style: context.sqType.displayL.copyWith(fontSize: 64),
            ),
          ),
          const SizedBox(height: 4),
          Text(unit, style: context.sqType.caps.copyWith(color: c.textSecondary)),
        ],
      ),
    );
    // Zurdo (F13-06): el "+" (el botón que más se pulsa) pasa a la izquierda.
    return Row(children: left ? [btn(true), center, btn(false)] : [btn(false), center, btn(true)]);
  }
}

class _PlatesCard extends StatelessWidget {
  const _PlatesCard({required this.r, required this.onTap});

  final PlateResult r;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final list = [for (final (kg, n) in r.perSide) ...List.filled(n, fmtPlate(kg))];
    return Material(
      color: c.bgSurface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        key: const Key('gym-plates'),
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: c.borderSubtle),
          ),
          child: Row(
            children: [
              for (final (kg, _) in r.perSide.take(4))
                Container(
                  width: 14,
                  height: 14,
                  margin: const EdgeInsets.only(right: 3),
                  decoration: BoxDecoration(color: plateColor(kg), shape: BoxShape.circle),
                ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l.gymPlatesLine(list.join(' + ')),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.sqType.bodyM.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Text(l.gymSee, style: context.sqType.bodyM.copyWith(color: c.accent, fontSize: 13)),
            ],
          ),
        ),
      ),
    );
  }
}

class _DoneButton extends StatefulWidget {
  const _DoneButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_DoneButton> createState() => _DoneButtonState();
}

class _DoneButtonState extends State<_DoneButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return GestureDetector(
      key: const Key('gym-done'),
      onTapDown: (_) => setState(() => _down = true),
      onTapCancel: () => setState(() => _down = false),
      onTapUp: (_) => setState(() => _down = false),
      onTap: () {
        unawaited(SqFeedback.setDone());
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _down ? 0.97 : 1,
        duration: const Duration(milliseconds: 90),
        child: Container(
          height: 132,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            gradient: LinearGradient(
              stops: const [0, 0.62, 0.62, 1],
              colors: [c.accent, c.accent, c.accentHover, c.accentHover],
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SqIcon(SqIcons.check, size: 40, color: c.textOnAccent),
              const SizedBox(width: 18),
              Text(widget.label, style: context.sqType.displayL.copyWith(color: c.textOnAccent)),
            ],
          ),
        ),
      ),
    );
  }
}

class _NextCard extends StatelessWidget {
  const _NextCard({required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    return Material(
      color: c.bgSurface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        key: const Key('gym-next'),
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: c.borderSubtle),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.gymNext, style: context.sqType.caps.copyWith(color: c.textMuted)),
                    const SizedBox(height: 4),
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.sqType.title.copyWith(fontSize: 16),
                    ),
                  ],
                ),
              ),
              SqIcon(SqIcons.chevron, size: 20, color: c.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}

/// F13-02 · Descanso a pantalla completa.
class _RestView extends ConsumerWidget {
  const _RestView({required this.state, required this.rest, required this.lastDone});

  final WorkoutState state;
  final RestState rest;
  final (String, int)? lastDone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final t = context.sqType;
    final timer = ref.read(restTimerProvider.notifier);
    final ex = state.exercise!;
    final i = ex.activeSlot;
    final nextLabel = i < 0
        ? ''
        : l.gymRestNext(
            lastDone != null && lastDone!.$1 != ex.plan.name
                ? '${ex.plan.name.toUpperCase()} · ${fmtKg(ex.slots[i].kg)} × ${ex.slots[i].reps}'
                : l.gymRestNextSet(i + 1, fmtKg(ex.slots[i].kg), ex.slots[i].reps),
          );
    final kicker = lastDone == null
        ? rest.title.toUpperCase()
        : l.gymRestKicker(lastDone!.$1.toUpperCase(), lastDone!.$2);
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          stops: const [0, 0.45, 0.45],
          colors: [c.bgBrand, c.bgBrand, c.bgBase],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 34, 24, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                kicker,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: t.kicker.copyWith(color: c.accent),
              ),
              const SizedBox(height: 4),
              Text(l.restToolTitle.toUpperCase(), style: t.displayM),
              const SizedBox(height: 28),
              Center(
                child: SizedBox(
                  width: 260,
                  height: 260,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned.fill(
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(end: 1 - rest.progress),
                          duration: const Duration(milliseconds: 400),
                          builder: (_, v, _) =>
                              CustomPaint(painter: RingPainter(v, c.accent, c.bgRaised, 14)),
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            fmtClock(rest.remainingSec),
                            key: const Key('gym-rest-clock'),
                            style: t.displayXl.copyWith(fontSize: 80),
                          ),
                          Text(
                            l.gymRestOf(fmtClock(rest.totalSec)),
                            style: t.caps.copyWith(color: c.textSecondary),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: SqButton(
                      key: const Key('gym-rest-minus'),
                      label: l.minus15,
                      variant: SqButtonVariant.secondary,
                      onPressed: () => timer.add(-15),
                    ),
                  ),
                  Expanded(
                    child: SqButton(
                      key: const Key('gym-rest-plus'),
                      label: l.plus15,
                      variant: SqButtonVariant.secondary,
                      onPressed: () => timer.add(15),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 72,
                child: SqButton(
                  key: const Key('gym-skip'),
                  label: l.gymSkip,
                  onPressed: timer.skip,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                nextLabel,
                textAlign: TextAlign.center,
                style: t.caps.copyWith(color: c.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Anillo de progreso (arranca arriba, sentido horario).
class RingPainter extends CustomPainter {
  RingPainter(this.value, this.color, this.track, this.width);

  final double value;
  final Color color;
  final Color track;
  final double width;

  @override
  void paint(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(width / 2, width / 2, size.width - width, size.height - width);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(r, 0, math.pi * 2, false, p..color = track);
    if (value > 0) {
      canvas.drawArc(r, -math.pi / 2, math.pi * 2 * value.clamp(0, 1), false, p..color = color);
    }
  }

  @override
  bool shouldRepaint(RingPainter old) => old.value != value || old.color != color;
}

/// F13-03 · Bloqueo táctil: mantener 1 s para desbloquear.
class _LockOverlay extends StatefulWidget {
  const _LockOverlay({required this.onUnlock});

  final VoidCallback onUnlock;

  @override
  State<_LockOverlay> createState() => _LockOverlayState();
}

class _LockOverlayState extends State<_LockOverlay> with SingleTickerProviderStateMixin {
  late final AnimationController _a = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
  );

  /// La verdad es un Timer de 1 s (el anillo solo lo pinta).
  Timer? _hold;

  void _down() {
    unawaited(_a.forward());
    _hold?.cancel();
    _hold = Timer(const Duration(seconds: 1), widget.onUnlock);
  }

  void _up() {
    _hold?.cancel();
    if (!mounted) return;
    unawaited(_a.reverse());
  }

  @override
  void dispose() {
    _hold?.cancel();
    _a.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    return Listener(
      key: const Key('gym-lock-overlay'),
      behavior: HitTestBehavior.opaque,
      onPointerDown: (_) => _down(),
      onPointerUp: (_) => _up(),
      onPointerCancel: (_) => _up(),
      child: ColoredBox(
        color: c.bgBase.withValues(alpha: 0.72),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 132,
                height: 132,
                child: AnimatedBuilder(
                  animation: _a,
                  builder: (_, _) => CustomPaint(
                    painter: RingPainter(0.25 + 0.75 * _a.value, c.accent, c.bgRaised, 6),
                    child: Center(
                      child: Container(
                        width: 104,
                        height: 104,
                        decoration: BoxDecoration(color: c.bgElevated, shape: BoxShape.circle),
                        child: Center(child: SqIcon(SqIcons.candado, size: 48, color: c.accent)),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Text(l.gymLocked, style: context.sqType.title),
              const SizedBox(height: 8),
              Text(l.gymLockHint, style: context.sqType.bodyM.copyWith(color: c.textSecondary)),
              const SizedBox(height: 4),
              Text(
                l.gymLockPocket,
                style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// F13-05 · Ajustes del modo gimnasio.
class _GymSettingsSheet extends ConsumerWidget {
  const _GymSettingsSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final g = ref.watch(gymSettingsProvider).value ?? const GymSettings();
    final n = ref.read(gymSettingsProvider.notifier);
    Widget row(String key, String icon, String label, String hint, bool v, ValueChanged<bool> f) =>
        Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
          decoration: BoxDecoration(
            color: c.bgSurface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: c.borderSubtle),
          ),
          child: Row(
            children: [
              SqIcon(icon, size: 20, color: c.accent),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: context.sqType.bodyM.copyWith(fontWeight: FontWeight.w700)),
                    Text(
                      hint,
                      style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted),
                    ),
                  ],
                ),
              ),
              SqToggle(key: Key(key), value: v, onChanged: f, semanticLabel: label),
            ],
          ),
        );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.gymTitle, style: context.sqType.title.copyWith(fontSize: 28)),
        const SizedBox(height: 16),
        row(
          'gym-opt-screen',
          SqIcons.sol,
          l.gymScreenOn,
          l.gymScreenOnHint,
          g.screenOn,
          (v) => n.save(g.copyWith(screenOn: v)),
        ),
        row(
          'gym-opt-vibration',
          SqIcons.rayo,
          l.gymVibration,
          l.gymVibrationHint,
          g.vibration,
          (v) => n.save(g.copyWith(vibration: v)),
        ),
        row(
          'gym-opt-sound',
          SqIcons.notificacion,
          l.gymSound,
          l.gymSoundHint,
          g.sound,
          (v) => n.save(g.copyWith(sound: v)),
        ),
        row(
          'gym-opt-lock',
          SqIcons.candado,
          l.gymAutoLock,
          l.gymAutoLockHint,
          g.autoLock,
          (v) => n.save(g.copyWith(autoLock: v)),
        ),
        const SizedBox(height: 8),
        Text(l.gymHand, style: context.sqType.caps.copyWith(color: c.textSecondary)),
        const SizedBox(height: 8),
        SqSegmented<bool>(
          key: const Key('gym-hand'),
          options: const [true, false],
          selected: g.leftHanded,
          labelOf: (v) => v ? l.gymLeft : l.gymRight,
          onChanged: (v) => n.save(g.copyWith(leftHanded: v)),
        ),
        const SizedBox(height: 28),
        SqButton(
          key: const Key('gym-ready'),
          label: l.gymReady,
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}
