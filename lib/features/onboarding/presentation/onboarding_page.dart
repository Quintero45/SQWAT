import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../application/onboarding_controller.dart';
import '../domain/onboarding_draft.dart';

/// Onboarding F01 (tarea 1.9): Bienvenida → Objetivo → Nivel y días → Nombre y unidades.
///
/// Aprenderás:
/// - "Formularios sin formularios": cada paso es UNA pregunta con opciones
///   grandes; no hay campos obligatorios salvo elegir.
/// - El borrador vive en [onboardingDraftProvider]; la BD solo se toca al final.
/// - "Saltar" guarda los valores por defecto: nadie se queda bloqueado.
/// - El permiso de notificaciones (F01-06) llega con el temporizador (tarea 1.20).
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  static const _steps = 4;
  int _step = 0;
  bool _saving = false;

  Future<void> _finish() async {
    setState(() => _saving = true);
    // Al guardar, la guarda del router nos lleva sola a Hoy.
    await ref
        .read(onboardingControllerProvider.notifier)
        .complete(ref.read(onboardingDraftProvider));
  }

  void _next() => _step == _steps - 1 ? _finish() : setState(() => _step++);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final draft = ref.watch(onboardingDraftProvider);
    void update(OnboardingDraft Function(OnboardingDraft) f) =>
        ref.read(onboardingDraftProvider.notifier).update(f);

    final (Widget body, String cta) = switch (_step) {
      0 => (const _Welcome(), l.onboardingStart),
      1 => (_GoalStep(draft: draft, onChanged: update), l.next),
      2 => (_LevelStep(draft: draft, onChanged: update), l.onboardingLevelCta),
      _ => (_NameStep(draft: draft, onChanged: update), l.onboardingFinish),
    };

    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _step--);
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(SqSpace.screen),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    for (var i = 0; i < _steps; i++)
                      Expanded(
                        child: Container(
                          height: 4,
                          margin: const EdgeInsets.only(right: SqSpace.xs),
                          decoration: BoxDecoration(
                            color: i <= _step ? c.accent : c.bgRaised,
                            borderRadius: BorderRadius.circular(SqRadius.pill),
                          ),
                        ),
                      ),
                    const SizedBox(width: SqSpace.m),
                    SqButton(
                      label: l.skip.toUpperCase(),
                      variant: SqButtonVariant.ghost,
                      size: SqButtonSize.s,
                      expand: false,
                      onPressed: _saving ? null : _finish,
                    ),
                  ],
                ),
                const SizedBox(height: SqSpace.l),
                Expanded(child: SingleChildScrollView(child: body)),
                const SizedBox(height: SqSpace.l),
                SqButton(label: cta, loading: _saving, onPressed: _saving ? null : _next),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.kicker, required this.title, this.body});

  final String kicker;
  final String title;
  final String? body;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(kicker.toUpperCase(), style: context.sqType.label.copyWith(color: c.accent)),
        const SizedBox(height: SqSpace.s),
        Text(title, style: context.sqType.displayL),
        if (body != null) ...[
          const SizedBox(height: SqSpace.s),
          Text(body!, style: context.sqType.bodyM.copyWith(color: c.textSecondary)),
        ],
        const SizedBox(height: SqSpace.xl),
      ],
    );
  }
}

class _Welcome extends StatelessWidget {
  const _Welcome();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Header(kicker: l.onboardingKicker, title: l.onboardingTitle, body: l.onboardingBody),
        const SizedBox(height: SqSpace.xxl),
        Center(child: SvgPicture.asset('assets/brand/sqwat_symbol.svg', height: 140)),
      ],
    );
  }
}

class _GoalStep extends StatelessWidget {
  const _GoalStep({required this.draft, required this.onChanged});

  final OnboardingDraft draft;
  final void Function(OnboardingDraft Function(OnboardingDraft)) onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final options = [
      ('fuerza', l.goalStrength, l.goalStrengthSub, Icons.fitness_center),
      ('musculo', l.goalMuscle, l.goalMuscleSub, Icons.bolt),
      ('constancia', l.goalConsistency, l.goalConsistencySub, Icons.local_fire_department),
      ('grasa', l.goalFat, l.goalFatSub, Icons.favorite_border),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(kicker: l.stepOf(1, 3), title: l.goalTitle, body: l.goalBody),
        for (final (id, title, sub, icon) in options) ...[
          SqOptionCard(
            title: title,
            subtitle: sub,
            icon: icon,
            selected: draft.goal == id,
            onTap: () => onChanged((d) => d.copyWith(goal: id)),
          ),
          const SizedBox(height: SqSpace.m),
        ],
      ],
    );
  }
}

class _LevelStep extends StatelessWidget {
  const _LevelStep({required this.draft, required this.onChanged});

  final OnboardingDraft draft;
  final void Function(OnboardingDraft Function(OnboardingDraft)) onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final options = [
      ('principiante', l.levelBeginner, l.levelBeginnerSub, 1),
      ('intermedio', l.levelIntermediate, l.levelIntermediateSub, 2),
      ('avanzado', l.levelAdvanced, l.levelAdvancedSub, 3),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(kicker: l.stepOf(2, 3), title: l.levelTitle, body: l.levelBody),
        for (final (id, title, sub, bars) in options) ...[
          SqOptionCard(
            title: title,
            subtitle: sub,
            selected: draft.level == id,
            trailing: _Bars(filled: bars, onAccent: draft.level == id),
            onTap: () => onChanged((d) => d.copyWith(level: id)),
          ),
          const SizedBox(height: SqSpace.m),
        ],
        const SizedBox(height: SqSpace.m),
        Text(l.daysPerWeek.toUpperCase(), style: context.sqType.label.copyWith(color: c.textMuted)),
        const SizedBox(height: SqSpace.s),
        Row(
          children: [
            for (var d = 1; d <= 7; d++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: SqSpace.xs),
                  child: SqChip(
                    label: '$d',
                    selected: draft.daysPerWeek == d,
                    onTap: () => onChanged((x) => x.copyWith(daysPerWeek: d)),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _Bars extends StatelessWidget {
  const _Bars({required this.filled, required this.onAccent});

  final int filled;
  final bool onAccent;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (var i = 1; i <= 3; i++)
          Container(
            width: 6,
            height: 8.0 + i * 6,
            margin: const EdgeInsets.only(left: 3),
            decoration: BoxDecoration(
              color: i <= filled
                  ? (onAccent ? c.textOnAccent : c.accent)
                  : (onAccent ? c.textOnAccent.withValues(alpha: 0.25) : c.bgRaised),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
      ],
    );
  }
}

class _NameStep extends StatefulWidget {
  const _NameStep({required this.draft, required this.onChanged});

  final OnboardingDraft draft;
  final void Function(OnboardingDraft Function(OnboardingDraft)) onChanged;

  @override
  State<_NameStep> createState() => _NameStepState();
}

class _NameStepState extends State<_NameStep> {
  late final _name = TextEditingController(text: widget.draft.name ?? '');

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final d = widget.draft;
    final lb = d.units == 'lb';
    // Se guarda en kg; el stepper muestra la unidad elegida.
    const kgPerLb = 0.45359237;
    final shown = d.bodyweightKg == null
        ? null
        : (lb ? d.bodyweightKg! / kgPerLb : d.bodyweightKg!);
    Text label(String s) =>
        Text(s.toUpperCase(), style: context.sqType.label.copyWith(color: c.textMuted));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(kicker: l.almostDone, title: l.nameTitle),
        label(l.yourName),
        const SizedBox(height: SqSpace.s),
        TextField(
          key: const Key('onboarding-name'),
          controller: _name,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(hintText: l.nameHint),
          onChanged: (v) => widget.onChanged((x) => x.copyWith(name: v)),
        ),
        const SizedBox(height: SqSpace.xl),
        label(l.units),
        const SizedBox(height: SqSpace.s),
        Row(
          children: [
            for (final u in ['kg', 'lb'])
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: SqSpace.s),
                  child: SqChip(
                    label: u.toUpperCase(),
                    selected: d.units == u,
                    onTap: () => widget.onChanged((x) => x.copyWith(units: u)),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: SqSpace.xl),
        label(l.bodyweightOptional),
        const SizedBox(height: SqSpace.s),
        Align(
          alignment: Alignment.centerLeft,
          child: SqStepper(
            label: l.bodyweight,
            value: (shown ?? (lb ? 165 : 75)).roundToDouble(),
            min: 30,
            max: 400,
            unit: d.units,
            onChanged: (v) =>
                widget.onChanged((x) => x.copyWith(bodyweightKg: () => lb ? v * kgPerLb : v)),
          ),
        ),
        const SizedBox(height: SqSpace.s),
        Text(l.bodyweightHelp, style: context.sqType.bodyM.copyWith(color: c.textMuted)),
      ],
    );
  }
}
