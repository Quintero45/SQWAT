import 'package:flutter/material.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../library/presentation/exercise_motion.dart' show ExerciseIllustrations;

/// Piezas de «Tu plan» (Figma F23-03…F23-10). Solo usan los tokens de `sqwat_theme`.

/// Cabecera: kicker Volt + título display 52 (Figma `Titulo`: gap 6, interlineado 49).
class PlanHeader extends StatelessWidget {
  const PlanHeader({required this.kicker, required this.title, super.key});

  final String kicker;
  final String title;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        Text(kicker.toUpperCase(), style: context.sqType.kicker.copyWith(color: c.accent)),
        Text(
          title.toUpperCase(),
          style: context.sqType.displayL.copyWith(
            fontSize: 52,
            height: 49 / 52,
            letterSpacing: -1.04,
            color: c.textPrimary,
          ),
        ),
      ],
    );
  }
}

/// Barra superior: atrás (44) y una nota muted a la derecha.
class PlanTopBar extends StatelessWidget {
  const PlanTopBar({super.key, this.hint, this.onBack});

  final String? hint;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SqIconButton(
          icon: SqIcons.atras,
          size: 44,
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          onPressed: onBack ?? () => Navigator.of(context).maybePop(),
        ),
        if (hint != null)
          Text(
            hint!,
            style: context.sqType.bodyM.copyWith(
              fontSize: 12,
              color: c.textMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
      ],
    );
  }
}

/// Chip de parámetro del plan (Figma `ChipPlan`): etiqueta caps + chevron y valor display 24.
class PlanChipTile extends StatelessWidget {
  const PlanChipTile({required this.label, required this.value, required this.onTap, super.key});

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return SqPressable(
      onTap: onTap,
      child: Semantics(
        button: true,
        label: '$label: $value',
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 12, 16),
          decoration: BoxDecoration(
            color: c.bgElevated,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: c.borderSubtle),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    label.toUpperCase(),
                    style: context.sqType.caps.copyWith(color: c.textSecondary),
                  ),
                  SqIcon(SqIcons.chevron, color: c.textMuted, size: 16),
                ],
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  value.toUpperCase(),
                  maxLines: 1,
                  style: context.sqType.title.copyWith(
                    fontSize: 24,
                    height: 23 / 24,
                    letterSpacing: -0.48,
                    color: c.textPrimary,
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

/// Aviso de lesiones (Figma `Lesiones`): fondo ember 10 %, borde ember, 56 alto.
class PlanInjuryCard extends StatelessWidget {
  const PlanInjuryCard({required this.title, required this.subtitle, super.key, this.onTap});

  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final card = Container(
      constraints: const BoxConstraints(minHeight: 56),
      padding: const EdgeInsets.fromLTRB(16, 8, 12, 8),
      decoration: BoxDecoration(
        color: c.ember.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: c.ember),
      ),
      child: Row(
        spacing: 12,
        children: [
          SqIcon(SqIcons.alerta, color: c.ember, size: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 1,
              children: [
                Text(
                  title,
                  style: context.sqType.bodyM.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: c.textPrimary,
                  ),
                ),
                Text(
                  subtitle,
                  style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textSecondary),
                ),
              ],
            ),
          ),
          if (onTap != null) SqIcon(SqIcons.chevron, color: c.textMuted, size: 20),
        ],
      ),
    );
    return onTap == null ? card : SqPressable(onTap: onTap!, child: card);
  }
}

/// Fila de día de la semana (Figma `Dia/*`): letra en cuadro Volt 40, nombre y meta, chevron.
class PlanWeekDayRow extends StatelessWidget {
  const PlanWeekDayRow({
    required this.letter,
    required this.title,
    required this.meta,
    required this.onTap,
    super.key,
  });

  final String letter;
  final String title;
  final String meta;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return SqPressable(
      onTap: onTap,
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: c.bgElevated,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: c.borderSubtle),
        ),
        child: Row(
          spacing: 12,
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: c.accent, borderRadius: BorderRadius.circular(8)),
              child: Text(
                letter.toUpperCase(),
                style: context.sqType.title.copyWith(
                  fontSize: 20,
                  height: 19 / 20,
                  letterSpacing: 0,
                  color: c.textOnAccent,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 2,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.sqType.bodyM.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: c.textPrimary,
                    ),
                  ),
                  Text(
                    meta,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textSecondary),
                  ),
                ],
              ),
            ),
            SqIcon(SqIcons.chevron, color: c.textMuted, size: 20),
          ],
        ),
      ),
    );
  }
}

/// Miniatura cuadrada 56 de un ejercicio (muñeco 3D recortado).
class PlanThumb extends StatelessWidget {
  const PlanThumb({required this.exerciseId, super.key});

  final String exerciseId;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final a = ExerciseIllustrations.thumbFor(exerciseId);
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 56,
        height: 56,
        child: a == null
            ? ColoredBox(color: c.bgRaised)
            : Image.asset(
                a,
                fit: BoxFit.cover,
                cacheWidth: 168,
                errorBuilder: (_, _, _) => ColoredBox(color: c.bgRaised),
              ),
      ),
    );
  }
}

/// Fila de ejercicio (Figma `Fila/*`): miniatura, etiqueta Volt/ember, nombre display 18, series.
/// Con [onSwap] muestra el botón ⇄ de 48; sin él (hoja de alternativas) es una tarjeta elegible.
class PlanExerciseRow extends StatelessWidget {
  const PlanExerciseRow({
    required this.exerciseId,
    required this.tag,
    required this.name,
    required this.sub,
    super.key,
    this.warn = false,
    this.selected = false,
    this.onSwap,
    this.swapKey,
    this.swapTooltip,
    this.onTap,
  });

  final String exerciseId;
  final String tag;
  final String name;
  final String sub;
  final bool warn;
  final bool selected;
  final VoidCallback? onSwap;
  final Key? swapKey;
  final String? swapTooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final body = Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: selected ? c.accent : c.borderSubtle, width: selected ? 2 : 1),
      ),
      child: Row(
        spacing: 12,
        children: [
          PlanThumb(exerciseId: exerciseId),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 3,
              children: [
                Text(
                  tag.toUpperCase(),
                  style: context.sqType.caps.copyWith(
                    fontSize: 10,
                    letterSpacing: 1,
                    color: warn ? c.ember : c.accent,
                  ),
                ),
                Text(
                  name.toUpperCase(),
                  style: context.sqType.title.copyWith(
                    fontSize: 18,
                    height: 20 / 18,
                    letterSpacing: 0,
                    fontStyle: FontStyle.normal,
                    fontWeight: FontWeight.w700,
                    color: c.textPrimary,
                  ),
                ),
                Text(
                  sub,
                  style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textSecondary),
                ),
              ],
            ),
          ),
          if (onSwap != null)
            SqPressable(
              key: swapKey,
              onTap: onSwap!,
              child: Semantics(
                button: true,
                label: swapTooltip,
                child: Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: c.bgRaised, shape: BoxShape.circle),
                  child: SqIcon(SqIcons.intercambiar, color: c.accent, size: 20),
                ),
              ),
            ),
        ],
      ),
    );
    return onTap == null ? body : SqPressable(onTap: onTap!, child: body);
  }
}

/// Etiqueta en píldora de 24 (Figma `CEtiqueta`): neutra o ember.
class PlanMetaTag extends StatelessWidget {
  const PlanMetaTag(this.label, {super.key, this.ember = false});

  final String label;
  final bool ember;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: ember ? c.ember.withValues(alpha: 0.12) : c.bgRaised,
        borderRadius: BorderRadius.circular(999),
        border: ember ? Border.all(color: c.ember) : null,
      ),
      child: Text(
        label.toUpperCase(),
        style: context.sqType.caps.copyWith(
          fontSize: 10,
          letterSpacing: 1,
          color: ember ? c.ember : c.textSecondary,
        ),
      ),
    );
  }
}

/// Hoja inferior de «Tu plan» (Figma F23-04/05/07): radio 24, asa 40×4, kicker caps, título 34.
Future<T?> showPlanSheet<T>(
  BuildContext context, {
  required String kicker,
  required String title,
  required Widget Function(BuildContext) body,
  String? intro,
  String? footnote,
  Widget? footer,
}) => showModalBottomSheet<T>(
  context: context,
  backgroundColor: Colors.transparent,
  isScrollControlled: true,
  useRootNavigator: true,
  builder: (ctx) {
    final c = ctx.sq;
    final max = MediaQuery.sizeOf(ctx).height * 0.9;
    return Container(
      constraints: BoxConstraints(maxHeight: max),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: c.borderSubtle)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 32),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: c.borderStrong,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 6,
                children: [
                  Text(
                    kicker.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.sqType.caps.copyWith(color: c.textSecondary),
                  ),
                  Text(
                    title.toUpperCase(),
                    style: context.sqType.displayM.copyWith(
                      fontSize: 34,
                      height: 32 / 34,
                      letterSpacing: -0.68,
                      color: c.textPrimary,
                    ),
                  ),
                  if (intro != null)
                    Text(
                      intro,
                      style: context.sqType.bodyM.copyWith(
                        fontSize: 13,
                        height: 18 / 13,
                        color: c.textSecondary,
                      ),
                    ),
                ],
              ),
              body(ctx),
              if (footnote != null)
                Text(
                  footnote,
                  style: context.sqType.bodyM.copyWith(
                    fontSize: 12,
                    height: 16 / 12,
                    color: c.textMuted,
                  ),
                ),
              ?footer,
            ],
          ),
        ),
      ),
    );
  },
);

/// Tarjeta «Armemos tu plan» de Hoy sin plan activo (Figma F23-02).
class PlanTodayCard extends StatelessWidget {
  const PlanTodayCard({
    required this.tag,
    required this.title,
    required this.body,
    required this.chips,
    required this.ctaLabel,
    required this.onTap,
    super.key,
    this.emberChip,
  });

  final String tag;

  /// Dos líneas separadas por `|`.
  final String title;
  final String body;
  final List<String> chips;
  final String? emberChip;
  final String ctaLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: c.bgBrand,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: SqPalette.moss700),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: SqPalette.moss700,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              tag.toUpperCase(),
              style: context.sqType.caps.copyWith(
                fontSize: 11,
                letterSpacing: 1,
                color: SqPalette.volt300,
              ),
            ),
          ),
          Text(
            title.replaceAll('|', '\n').toUpperCase(),
            style: context.sqType.displayL.copyWith(
              fontSize: 44,
              height: 0.95,
              letterSpacing: -0.88,
              color: c.textPrimary,
            ),
          ),
          Text(
            body,
            style: context.sqType.bodyM.copyWith(
              fontSize: 14,
              height: 20 / 14,
              color: c.textSecondary,
            ),
          ),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final t in chips) PlanMetaTag(t),
              if (emberChip != null) PlanMetaTag(emberChip!, ember: true),
            ],
          ),
          SqButton(key: const Key('today-build-cta'), label: ctaLabel, onPressed: onTap),
        ],
      ),
    );
  }
}
