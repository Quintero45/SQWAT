import 'package:flutter/material.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../domain/injury_rules.dart';

/// Datos del perfil rápido (F18-01). Todo opcional: null = no contestado.
class QuickProfile {
  const QuickProfile({this.gender, this.ageYears, this.heightCm, this.weightKg});

  /// hombre · mujer · otro · nd
  final String? gender;
  final int? ageYears;
  final double? heightCm;
  final double? weightKg;

  QuickProfile copyWith({
    String? Function()? gender,
    int? Function()? ageYears,
    double? Function()? heightCm,
    double? Function()? weightKg,
  }) => QuickProfile(
    gender: gender == null ? this.gender : gender(),
    ageYears: ageYears == null ? this.ageYears : ageYears(),
    heightCm: heightCm == null ? this.heightCm : heightCm(),
    weightKg: weightKg == null ? this.weightKg : weightKg(),
  );
}

String genderLabel(AppLocalizations l, String g) => switch (g) {
  'hombre' => l.genderMale,
  'mujer' => l.genderFemale,
  'otro' => l.genderOther,
  _ => l.genderNone,
};

/// Formulario F18-01: chips de género, 3 ruedas (edad · altura · peso) y la
/// tarjeta del IMC en vivo. Se usa en el onboarding y en Ajustes › Perfil rápido.
class QuickProfileForm extends StatelessWidget {
  const QuickProfileForm({required this.value, required this.onChanged, super.key});

  final QuickProfile value;
  final ValueChanged<QuickProfile> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final caps = context.sqType.caps.copyWith(
      fontSize: 10,
      letterSpacing: 1.5,
      color: c.textSecondary,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.pfGender.toUpperCase(), style: caps),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final g in const ['hombre', 'mujer', 'otro', 'nd'])
              SqChip(
                key: Key('gender-$g'),
                label: genderLabel(l, g),
                selected: value.gender == g,
                onTap: () => onChanged(value.copyWith(gender: () => value.gender == g ? null : g)),
              ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          spacing: 15,
          children: [
            Expanded(
              child: SqWheel(
                key: const Key('wheel-age'),
                label: l.pfAge,
                unit: l.pfYears,
                min: 14,
                max: 90,
                value: value.ageYears,
                fallback: 28,
                onChanged: (v) => onChanged(value.copyWith(ageYears: () => v)),
              ),
            ),
            Expanded(
              child: SqWheel(
                key: const Key('wheel-height'),
                label: l.pfHeight,
                unit: 'cm',
                min: 130,
                max: 215,
                value: value.heightCm?.round(),
                fallback: 172,
                onChanged: (v) => onChanged(value.copyWith(heightCm: () => v.toDouble())),
              ),
            ),
            Expanded(
              child: SqWheel(
                key: const Key('wheel-weight'),
                label: l.pfWeight,
                unit: 'kg',
                min: 35,
                max: 200,
                value: value.weightKg?.round(),
                fallback: 75,
                onChanged: (v) => onChanged(value.copyWith(weightKg: () => v.toDouble())),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        BmiCard(kg: value.weightKg, cm: value.heightCm),
        const SizedBox(height: 16),
        Text(l.bmiNote, style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted)),
        Text(l.bmiNote2, style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted)),
      ],
    );
  }
}

/// Rueda de valores (Figma `wheel`): 150 alto, banda S3 en el centro, el valor
/// elegido en Volt 34 y los vecinos en gris 20. Hasta que la tocas muestra el
/// valor típico atenuado (no se guarda nada si no la mueves).
class SqWheel extends StatefulWidget {
  const SqWheel({
    required this.label,
    required this.unit,
    required this.min,
    required this.max,
    required this.value,
    required this.fallback,
    required this.onChanged,
    super.key,
  });

  final String label;
  final String unit;
  final int min;
  final int max;
  final int? value;
  final int fallback;
  final ValueChanged<int> onChanged;

  @override
  State<SqWheel> createState() => _SqWheelState();
}

class _SqWheelState extends State<SqWheel> {
  late final FixedExtentScrollController _ctl = FixedExtentScrollController(
    initialItem: (widget.value ?? widget.fallback).clamp(widget.min, widget.max) - widget.min,
  );

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final set = widget.value != null;
    final sel = (widget.value ?? widget.fallback) - widget.min;
    return Semantics(
      label: widget.label,
      value: set ? '${widget.value} ${widget.unit}' : '—',
      increasedValue: '${widget.min + sel + 1} ${widget.unit}',
      decreasedValue: '${widget.min + sel - 1} ${widget.unit}',
      onIncrease: () => _ctl.animateToItem(sel + 1, duration: SqMotion.tab, curve: Curves.easeOut),
      onDecrease: () => _ctl.animateToItem(sel - 1, duration: SqMotion.tab, curve: Curves.easeOut),
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          color: c.bgSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: c.borderSubtle),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 14,
              top: 12,
              child: Text(
                widget.label.toUpperCase(),
                style: context.sqType.caps.copyWith(
                  fontSize: 10,
                  letterSpacing: 1.5,
                  color: c.textSecondary,
                ),
              ),
            ),
            Positioned(
              left: 8,
              right: 8,
              top: 62,
              height: 44,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: c.bgRaised,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            Positioned.fill(
              top: 36,
              bottom: 4,
              child: ExcludeSemantics(
                child: ExcludeSemantics(
                  child: ListWheelScrollView.useDelegate(
                    controller: _ctl,
                    itemExtent: 34,
                    diameterRatio: 3,
                    physics: const FixedExtentScrollPhysics(),
                    onSelectedItemChanged: (i) {
                      SqFeedback.tap();
                      widget.onChanged(widget.min + i);
                    },
                    childDelegate: ListWheelChildBuilderDelegate(
                      childCount: widget.max - widget.min + 1,
                      builder: (context, i) {
                        final on = i == sel;
                        return Center(
                          child: Padding(
                            padding: EdgeInsets.only(right: on ? 20 : 0),
                            child: Text(
                              '${widget.min + i}',
                              style: context.sqType.displayM.copyWith(
                                fontSize: on ? 34 : 20,
                                height: 1,
                                color: on ? (set ? c.accent : c.textSecondary) : c.textMuted,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 14,
              top: 76,
              child: IgnorePointer(
                child: Text(
                  widget.unit,
                  style: context.sqType.bodyM.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: c.textSecondary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tarjeta del IMC (F18-01): valor Volt 52, insignia de categoría y barra de 4
/// segmentos BAJO · NORMAL · SOBREPESO · OBESIDAD con un punto donde estás.
class BmiCard extends StatelessWidget {
  const BmiCard({required this.kg, required this.cm, super.key, this.onInfo});

  final double? kg;
  final double? cm;
  final VoidCallback? onInfo;

  static const segColors = [
    SqPalette.sky500,
    SqPalette.moss300,
    SqPalette.amber500,
    SqPalette.red500,
  ];

  static String badge(AppLocalizations l, double v) => switch (bmiBand(v)) {
    0 => l.bmiBadgeLow,
    1 => l.bmiBadgeNormal,
    2 => v < 27.5 ? l.bmiBadgeOverLight : l.bmiBadgeOver,
    _ => l.bmiBadgeObese,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final v = bmi(kg, cm);
    final band = v == null ? null : bmiBand(v);
    final col = band == null ? c.textMuted : segColors[band];
    final small = context.sqType.caps.copyWith(fontSize: 8, color: c.textMuted, letterSpacing: .5);
    return Container(
      key: const Key('bmi-card'),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: c.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                l.bmiTitle.toUpperCase(),
                style: context.sqType.caps.copyWith(
                  fontSize: 11,
                  letterSpacing: 1.5,
                  color: c.textSecondary,
                ),
              ),
              const SizedBox(width: 8),
              if (onInfo != null) InfoDot(onTap: onInfo!),
            ],
          ),
          Row(
            children: [
              Text(
                v == null ? '—' : v.toStringAsFixed(1).replaceAll('.', ','),
                style: context.sqType.displayL.copyWith(fontSize: 52, color: c.accent, height: 1.1),
              ),
              const SizedBox(width: 14),
              if (v != null)
                Container(
                  height: 26,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Color.lerp(SqPalette.ink950, col, .22),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Text(
                    badge(l, v).toUpperCase(),
                    style: context.sqType.caps.copyWith(fontSize: 9, color: col),
                  ),
                )
              else
                Expanded(
                  child: Text(
                    l.bmiEmpty,
                    style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          SizedBox(
            height: 14,
            child: LayoutBuilder(
              builder: (context, box) {
                final w = (box.maxWidth - 12) / 4;
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    for (var i = 0; i < 4; i++)
                      Positioned(
                        left: i * (w + 4),
                        top: 4,
                        width: w,
                        height: 6,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: segColors[i].withValues(alpha: v == null ? .35 : 1),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    if (v != null)
                      AnimatedPositioned(
                        duration: context.reduceMotion ? Duration.zero : SqMotion.tab,
                        left: (box.maxWidth * bmiBarPos(v) - 7).clamp(-2, box.maxWidth - 12),
                        top: 0,
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: c.textPrimary,
                            shape: BoxShape.circle,
                            border: Border.all(color: SqPalette.ink950, width: 2),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              for (final s in [l.bmiLow, l.bmiNormal, l.bmiOver, l.bmiObese])
                Expanded(child: Text(s.toUpperCase(), style: small)),
            ],
          ),
        ],
      ),
    );
  }
}

/// ⓘ de ayuda (Figma `info`): círculo 16 con "i". Área táctil de 44.
class InfoDot extends StatelessWidget {
  const InfoDot({required this.onTap, super.key, this.color, this.semantic});

  final VoidCallback onTap;
  final Color? color;
  final String? semantic;

  @override
  Widget build(BuildContext context) {
    final col = color ?? context.sq.textSecondary;
    return Semantics(
      button: true,
      label: semantic ?? 'Ayuda',
      child: InkResponse(
        onTap: onTap,
        radius: 22,
        child: SizedBox(
          width: 28,
          height: 28,
          child: Center(
            child: Container(
              width: 16,
              height: 16,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: col, width: 1.5),
              ),
              child: Text(
                'i',
                style: context.sqType.bodyM.copyWith(
                  fontSize: 10,
                  height: 1,
                  fontWeight: FontWeight.w800,
                  color: col,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
