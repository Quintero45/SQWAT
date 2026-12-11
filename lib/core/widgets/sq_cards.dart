import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import 'sq_icon.dart';
import 'sq_motion.dart';
import 'sq_shapes.dart';

/// Superficie base de tarjeta (Figma: ink-800, radio 18, borde ink-600 de 1).
class SqCard extends StatelessWidget {
  const SqCard({
    required this.child,
    super.key,
    this.padding = const EdgeInsets.all(16),
    this.color,
    this.borderColor,
    this.radius = 18,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final Color? borderColor;
  final double radius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final box = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? c.bgElevated,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor ?? c.borderSubtle),
      ),
      child: child,
    );
    return onTap == null ? box : SqPressable(onTap: onTap!, child: box);
  }
}

/// Tarjeta de rutina (Figma `wcard`, 112 alto): panel diagonal moss + "W" + chevron.
class SqWorkoutCard extends StatelessWidget {
  const SqWorkoutCard({
    required this.title,
    required this.meta,
    super.key,
    this.selected = false,
    this.onTap,
    this.tags = const [],
    this.trailing,
  });

  final String title;
  final String meta;
  final bool selected;
  final VoidCallback? onTap;
  final List<Widget> tags;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final card = Container(
      constraints: const BoxConstraints(minHeight: 112),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: selected ? c.accent : c.borderSubtle, width: selected ? 2 : 1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(17),
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: SqDiagonalPanel(color: c.bgBrand, topInset: 90, bottomInset: 130),
              ),
            ),
            const Positioned(
              right: 22,
              top: 28,
              child: SqMark(width: 62, color: SqPalette.moss700),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 14, 16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (tags.isNotEmpty) ...[
                          Wrap(spacing: 6, runSpacing: 6, children: tags),
                          const SizedBox(height: 8),
                        ],
                        Text(
                          title.toUpperCase(),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: context.sqType.title.copyWith(fontSize: 30),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          meta,
                          style: context.sqType.bodyM.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: c.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  trailing ?? SqIcon(SqIcons.chevron, color: c.accent),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    return onTap == null ? card : SqPressable(onTap: onTap!, child: card);
  }
}

/// Tarjeta de dato (Figma `statcard`, 112 alto): etiqueta, valor display 48, unidad, tendencia.
class SqStatCard extends StatelessWidget {
  const SqStatCard({
    required this.label,
    required this.value,
    super.key,
    this.unit = '',
    this.trend,
    this.accent = false,
    this.numeric,
    this.info,
  });

  final String label;
  final String value;

  /// Botón ⓘ opcional junto a la etiqueta (Fase 5, F19-06).
  final Widget? info;
  final String unit;
  final String? trend;
  final bool accent;

  /// Si se da, el valor "cuenta" hasta este número al aparecer.
  final double? numeric;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final fg = accent ? c.textOnAccent : c.textPrimary;
    final mu = accent ? c.textOnAccent : c.textSecondary;
    final valueStyle = context.sqType.displayM.copyWith(fontSize: 48, color: fg);
    return Container(
      height: 112,
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 12),
      decoration: BoxDecoration(
        color: accent ? c.accent : c.bgElevated,
        borderRadius: BorderRadius.circular(18),
        border: accent ? null : Border.all(color: c.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Se encoge en vez de cortar ("DURACI…") en 360 dp o con texto grande.
          Row(
            children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    label.toUpperCase(),
                    maxLines: 1,
                    style: context.sqType.caps.copyWith(color: mu),
                  ),
                ),
              ),
              if (info != null) ...[const SizedBox(width: 6), info!],
            ],
          ),
          // Expanded: si no cabe (valor grande + tendencia) el número se encoge, no desborda.
          Expanded(
            child: Align(
              alignment: Alignment.bottomLeft,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    if (numeric != null)
                      SqCountUp(value: numeric!, text: value, style: valueStyle)
                    else
                      Text(value, style: valueStyle),
                    const SizedBox(width: 4),
                    Text(
                      unit,
                      style: context.sqType.label.copyWith(
                        fontSize: 16,
                        letterSpacing: 0,
                        color: mu,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (trend != null) ...[
            const SizedBox(height: 2),
            Text(
              trend!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.sqType.caps.copyWith(
                fontSize: 12,
                letterSpacing: 0,
                color: accent ? SqPalette.moss700 : SqPalette.moss300,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Tarjeta de racha Volt (Figma `streak`, 150 alto) con los 7 días de la semana.
class SqStreakCard extends StatelessWidget {
  const SqStreakCard({
    required this.days,
    required this.trainedWeekdays,
    required this.title,
    required this.subtitle,
    required this.weekdayLetters,
    super.key,
  });

  final int days;

  /// Días (1 = lunes) de esta semana con sesión.
  final Set<int> trainedWeekdays;
  final String title;
  final String subtitle;
  final List<String> weekdayLetters;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final ink = c.textOnAccent;
    return Container(
      height: 150,
      decoration: BoxDecoration(color: c.accent, borderRadius: BorderRadius.circular(22)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            const Positioned.fill(
              child: CustomPaint(
                painter: SqDiagonalPanel(
                  color: SqPalette.volt600,
                  topInset: 150,
                  bottomInset: 220,
                  corner: 22,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 10),
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        SqCountUp(
                          value: days.toDouble(),
                          text: '$days',
                          style: context.sqType.displayXl.copyWith(fontSize: 96, color: ink),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title.toUpperCase(),
                                style: context.sqType.title.copyWith(fontSize: 18, color: ink),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                subtitle,
                                style: context.sqType.bodyM.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: ink,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      for (var d = 1; d <= 7; d++)
                        Container(
                          width: 28,
                          height: 28,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: trainedWeekdays.contains(d) ? ink : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                            border: trainedWeekdays.contains(d)
                                ? null
                                : Border.all(color: ink, width: 2),
                          ),
                          child: Text(
                            weekdayLetters[d - 1],
                            style: context.sqType.caps.copyWith(
                              fontSize: 12,
                              letterSpacing: 0,
                              color: trainedWeekdays.contains(d) ? c.accent : ink,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
