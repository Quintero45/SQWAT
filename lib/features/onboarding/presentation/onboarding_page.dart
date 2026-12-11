import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/notifications/notifications.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../help/presentation/tutorial.dart';
import '../../injuries/presentation/injury_widgets.dart';
import '../../injuries/presentation/profile_widgets.dart';
import '../../plans/data/plan_repository.dart' show equipmentCountsProvider;
import '../../plans/presentation/equipment_picker.dart';
import '../application/onboarding_controller.dart';
import '../domain/onboarding_draft.dart';

/// Onboarding F01 + F18 (tareas 1.9, 1.20 y Fase 5): Bienvenida → Perfil rápido →
/// Objetivo → Nivel y días → Equipo (7C) → Molestias → Nombre y unidades → Notificaciones → Tutorial F19.
///
/// Aprenderás:
/// - Cada paso es UNA pregunta con opciones grandes; nada obligatorio salvo elegir.
/// - El borrador vive en [onboardingDraftProvider]; la BD solo se toca al final.
/// - "Saltar" guarda los valores por defecto: nadie se queda bloqueado.
/// - El permiso de notificaciones (Android 13+) se pide con contexto, nunca de golpe.
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  int _step = 0;
  bool _saving = false;

  /// Tras los permisos (o "Saltar") va el tutorial F19; al acabarlo se guarda todo.
  Future<void> _finish({bool askNotifications = false}) async {
    if (askNotifications) await ref.read(notificationsProvider).requestPermission();
    if (mounted) setState(() => _step = _tutorial);
  }

  Future<void> _complete() async {
    if (_saving) return;
    setState(() => _saving = true);
    // Al guardar, la guarda del router nos lleva sola a Hoy.
    await ref
        .read(onboardingControllerProvider.notifier)
        .complete(ref.read(onboardingDraftProvider));
  }

  static const _tutorial = 8;

  void _next() => setState(() => _step++);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final draft = ref.watch(onboardingDraftProvider);
    void update(OnboardingDraft Function(OnboardingDraft) f) =>
        ref.read(onboardingDraftProvider.notifier).update(f);

    final Widget page = switch (_step) {
      0 => _Frame(
        step: 0,
        onSkip: _saving ? null : _finish,
        header: _Header(
          kicker: l.onboardingKicker,
          title: l.onboardingTitle,
          body: l.onboardingBody,
        ),
        background: const _WelcomeHero(),
        cta: SqButton(label: l.onboardingStart, onPressed: _next),
      ),
      // F18-01: perfil rápido, todo opcional.
      1 => _Frame(
        step: 0,
        onSkip: _saving ? null : _finish,
        header: _Header(kicker: l.pfKicker, title: l.pfTitle, body: l.pfBody, titleSize: 40),
        body: QuickProfileForm(
          value: QuickProfile(
            gender: draft.gender,
            ageYears: draft.ageYears,
            heightCm: draft.heightCm,
            weightKg: draft.bodyweightKg,
          ),
          onChanged: (q) => update(
            (d) => d.copyWith(
              gender: () => q.gender,
              ageYears: () => q.ageYears,
              heightCm: () => q.heightCm,
              bodyweightKg: () => q.weightKg,
            ),
          ),
        ),
        cta: SqButton(label: l.next, onPressed: _next),
      ),
      2 => _Frame(
        step: 1,
        onSkip: _saving ? null : _finish,
        header: _Header(kicker: l.stepOf(2, 4), title: l.goalTitle, body: l.goalBody),
        body: _GoalStep(draft: draft, onChanged: update),
        cta: SqButton(label: l.next, onPressed: _next),
      ),
      3 => _Frame(
        step: 1,
        onSkip: _saving ? null : _finish,
        header: _Header(kicker: l.stepOf(2, 4), title: l.levelTitle, body: l.levelBody),
        body: _LevelStep(draft: draft, onChanged: update),
        cta: SqButton(label: l.onboardingLevelCta, onPressed: _next),
      ),
      // Fase 7C: dónde entrenas (el generador de planes solo usa ese equipo).
      4 => _Frame(
        step: 1,
        onSkip: _saving ? null : _finish,
        header: _Header(kicker: l.stepOf(2, 4), title: l.equipTitle, body: l.equipBody),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            EquipmentOptions(
              key: const Key('onb-equipment'),
              selected: draft.equipment,
              counts: ref.watch(equipmentCountsProvider).value ?? const {},
              onSelect: (p) => update((d) => d.copyWith(equipment: p)),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                SqIcon(SqIcons.info, color: context.sq.textMuted, size: 18),
                Expanded(
                  child: Text(
                    l.equipInjuryNote,
                    style: context.sqType.bodyM.copyWith(
                      fontSize: 12,
                      height: 16 / 12,
                      color: context.sq.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        cta: SqButton(label: l.next, onPressed: _next),
      ),
      // F18-03/04: lesiones o molestias.
      5 => _Frame(
        step: 2,
        onSkip: _saving ? null : _finish,
        header: _Header(kicker: l.injKicker, title: l.injTitle, body: l.injBody, titleSize: 44),
        body: InjuryEditor(
          marks: draft.injuries,
          onChanged: (list) => update((d) => d.copyWith(injuries: list)),
        ),
        cta: SqButton(label: l.next, onPressed: _next),
      ),
      6 => _Frame(
        step: 3,
        onSkip: null,
        header: _Header(kicker: l.almostDone, title: l.nameTitle),
        body: _NameStep(draft: draft, onChanged: update),
        cta: SqButton(label: l.onboardingFinish, onPressed: _next),
      ),
      7 => _NotificationsStep(
        saving: _saving,
        onEnable: () => _finish(askNotifications: true),
        onLater: _finish,
      ),
      _ => TutorialFlow(onDone: _complete),
    };

    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_saving && _step != _tutorial) setState(() => _step--);
      },
      child: Scaffold(
        resizeToAvoidBottomInset: _step == 6,
        body: AnimatedSwitcher(
          duration: context.reduceMotion ? Duration.zero : const Duration(milliseconds: 260),
          switchInCurve: Curves.easeOutCubic,
          transitionBuilder: (child, a) => FadeTransition(
            opacity: a,
            child: SlideTransition(
              position: Tween(begin: const Offset(0.06, 0), end: Offset.zero).animate(a),
              child: child,
            ),
          ),
          child: KeyedSubtree(key: ValueKey(_step), child: page),
        ),
      ),
    );
  }
}

/// Marco común F01-02…05 + F18: 4 segmentos de progreso + SALTAR, cabecera, cuerpo y CTA abajo.
class _Frame extends StatelessWidget {
  const _Frame({
    required this.step,
    required this.header,
    required this.cta,
    required this.onSkip,
    this.body,
    this.background,
  });

  final int step;
  final Widget header;
  final Widget? body;
  final Widget? background;
  final Widget cta;
  final VoidCallback? onSkip;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    return Stack(
      children: [
        ?background,
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 24,
                  child: Row(
                    children: [
                      for (var i = 0; i < 4; i++)
                        AnimatedContainer(
                          duration: SqMotion.tab,
                          width: 32,
                          height: 5,
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                            color: i <= step ? c.accent : c.bgRaised,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      const Spacer(),
                      if (onSkip != null)
                        Semantics(
                          button: true,
                          child: InkWell(
                            onTap: onSkip,
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Text(
                                l.skip.toUpperCase(),
                                style: context.sqType.caps.copyWith(
                                  fontSize: 13,
                                  letterSpacing: 1,
                                  color: c.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 26),
                header,
                if (body != null)
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(top: 24),
                      child: body,
                    ),
                  )
                else
                  const Spacer(),
                const SizedBox(height: 16),
                cta,
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Antetítulo Volt + título display de 56 en varias líneas (`|` separa líneas) + subtítulo.
class _Header extends StatelessWidget {
  const _Header({required this.kicker, required this.title, this.body, this.titleSize = 56});

  final String kicker;
  final String title;
  final String? body;
  final double titleSize;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(kicker.toUpperCase(), style: context.sqType.kicker.copyWith(color: c.accent)),
        const SizedBox(height: 12),
        Text(
          title.split('|').join('\n').toUpperCase(),
          style: context.sqType.displayL.copyWith(fontSize: titleSize, height: 54 / 56),
        ),
        if (body != null) ...[
          const SizedBox(height: 10),
          Text(
            body!,
            style: context.sqType.bodyM.copyWith(
              fontWeight: FontWeight.w600,
              color: c.textSecondary,
            ),
          ),
        ],
      ],
    );
  }
}

/// F01-02: banda Volt diagonal con el wordmark sangrado (recortado del SVG de Figma).
class _WelcomeHero extends StatelessWidget {
  const _WelcomeHero();

  @override
  Widget build(BuildContext context) => Positioned(
    left: 0,
    right: 0,
    bottom: 144,
    child: AspectRatio(
      aspectRatio: 390 / 370,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: context.reduceMotion ? 1 : 0, end: 1),
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
        builder: (_, t, child) => Opacity(
          opacity: t,
          child: Transform.translate(offset: Offset(0, 40 * (1 - t)), child: child),
        ),
        child: const SqArtwork(SqArt.welcomeHero, fit: BoxFit.fill),
      ),
    ),
  );
}

class _GoalStep extends StatelessWidget {
  const _GoalStep({required this.draft, required this.onChanged});

  final OnboardingDraft draft;
  final void Function(OnboardingDraft Function(OnboardingDraft)) onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final options = [
      ('fuerza', l.goalStrength, l.goalStrengthSub, SqIcons.mancuerna),
      ('musculo', l.goalMuscle, l.goalMuscleSub, SqIcons.energia),
      ('constancia', l.goalConsistency, l.goalConsistencySub, SqIcons.racha),
      ('grasa', l.goalFat, l.goalFatSub, SqIcons.corazon),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, (id, title, sub, icon)) in options.indexed) ...[
          SqStagger(
            index: i,
            child: SqOptionCard(
              title: title,
              subtitle: sub,
              icon: icon,
              selected: draft.goal == id,
              onTap: () => onChanged((d) => d.copyWith(goal: id)),
            ),
          ),
          const SizedBox(height: 14),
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
        for (final (i, (id, title, sub, bars)) in options.indexed) ...[
          SqStagger(
            index: i,
            child: SqOptionCard(
              title: title,
              subtitle: sub,
              selected: draft.level == id,
              trailing: _Bars(filled: bars, onAccent: draft.level == id),
              onTap: () => onChanged((d) => d.copyWith(level: id)),
            ),
          ),
          const SizedBox(height: 14),
        ],
        const SizedBox(height: 14),
        SqSectionLabel(l.daysPerWeek),
        const SizedBox(height: 10),
        Row(
          children: [
            for (var d = 1; d <= 7; d++) ...[
              if (d > 1) const SizedBox(width: 6),
              Expanded(
                child: _DayBox(
                  label: '$d',
                  selected: draft.daysPerWeek == d,
                  onTap: () => onChanged((x) => x.copyWith(daysPerWeek: d)),
                  color: c,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

/// Caja de día (Figma `Day/N`): 43×44, radio 10, número display 22.
class _DayBox extends StatelessWidget {
  const _DayBox({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.color,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final SqwatColors color;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    button: true,
    child: SqPressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: SqMotion.tab,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? color.accent : color.bgElevated,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: selected ? color.accent : color.borderSubtle),
        ),
        child: Text(
          label,
          style: context.sqType.title.copyWith(
            fontSize: 22,
            color: selected ? color.textOnAccent : color.textPrimary,
          ),
        ),
      ),
    ),
  );
}

/// Barras de nivel (Figma `Level`): 3 barras de 10 de ancho que crecen.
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
        for (var j = 0; j < 3; j++)
          Container(
            width: 10,
            height: 18.0 + j * 12,
            margin: const EdgeInsets.only(left: 4),
            decoration: BoxDecoration(
              color: j < filled
                  ? (onAccent ? c.textOnAccent : c.accent)
                  : (onAccent ? c.accentPressed : c.bgRaised),
              borderRadius: BorderRadius.circular(3),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.yourName.toUpperCase(),
          style: context.sqType.caps.copyWith(fontSize: 12, color: c.textSecondary),
        ),
        const SizedBox(height: 10),
        TextField(
          key: const Key('onboarding-name'),
          controller: _name,
          textCapitalization: TextCapitalization.words,
          style: context.sqType.bodyL,
          decoration: InputDecoration(hintText: l.nameHint),
          onChanged: (v) => widget.onChanged((x) => x.copyWith(name: v)),
        ),
        const SizedBox(height: 28),
        SqSectionLabel(l.units),
        const SizedBox(height: 12),
        SqSegmented<String>(
          options: const ['kg', 'lb'],
          selected: d.units,
          labelOf: (u) => u.toUpperCase(),
          onChanged: (u) => widget.onChanged((x) => x.copyWith(units: u)),
        ),
        const SizedBox(height: 28),
        SqSectionLabel(l.bodyweightOptional),
        const SizedBox(height: 12),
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
        const SizedBox(height: 12),
        Text(
          l.bodyweightHelp,
          style: context.sqType.bodyM.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: c.textMuted,
          ),
        ),
      ],
    );
  }
}

/// F01-06: panel moss diagonal + ilustración de la notificación (recortada de Figma).
class _NotificationsStep extends StatelessWidget {
  const _NotificationsStep({required this.saving, required this.onEnable, required this.onLater});

  final bool saving;
  final VoidCallback onEnable;
  final VoidCallback onLater;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final title = context.sqType.displayM.copyWith(fontSize: 44);
    return Stack(
      children: [
        Positioned.fill(child: CustomPaint(painter: _MossSlab(c.bgBrand))),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
            child: Column(
              children: [
                const Spacer(flex: 2),
                const SqArtwork(SqArt.notifications, width: 251, height: 190),
                const Spacer(flex: 3),
                Text(l.notifTitle1, textAlign: TextAlign.center, style: title),
                Text(
                  l.notifTitle2,
                  textAlign: TextAlign.center,
                  style: title.copyWith(color: c.accent),
                ),
                const SizedBox(height: 12),
                Text(
                  l.notifBody,
                  textAlign: TextAlign.center,
                  style: context.sqType.bodyM.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: c.textSecondary,
                  ),
                ),
                const SizedBox(height: 24),
                SqButton(
                  label: l.notifEnable,
                  icon: SqIcons.notificacion,
                  loading: saving,
                  onPressed: saving ? null : onEnable,
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: saving ? null : onLater,
                  child: Text(
                    l.notNow,
                    style: context.sqType.bodyM.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: c.textSecondary,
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

/// Polígono moss de F01-06 (0,140 → 390,100 → 390,520 → 0,560 sobre 390×844).
class _MossSlab extends CustomPainter {
  const _MossSlab(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size s) {
    final k = s.height / 844;
    final p = Path()
      ..moveTo(0, 140 * k)
      ..lineTo(s.width, 100 * k)
      ..lineTo(s.width, 520 * k)
      ..lineTo(0, 560 * k)
      ..close();
    canvas.drawPath(p, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_MossSlab old) => old.color != color;
}
