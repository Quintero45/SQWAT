import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import '../feedback/sq_feedback.dart';
import 'sq_icon.dart';
import 'sq_shapes.dart';

/// Chip de filtro/selección (Figma hoja 03): píldora de 36, Manrope 700 15.
/// default ink-800 + borde · selected Volt · pressed borde Volt · disabled apagado.
class SqChip extends StatefulWidget {
  const SqChip({required this.label, required this.selected, super.key, this.onTap, this.icon});

  final String label;
  final bool selected;
  final String? icon;

  /// null = deshabilitado.
  final VoidCallback? onTap;

  @override
  State<SqChip> createState() => _SqChipState();
}

class _SqChipState extends State<SqChip> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final enabled = widget.onTap != null;
    final (Color bg, Color fg, Color? border) = !enabled
        ? (c.bgSurface, c.textMuted, c.bgRaised)
        : widget.selected
        ? (c.accent, c.textOnAccent, null)
        : _pressed
        ? (c.bgRaised, c.accent, c.accent)
        : (c.bgElevated, c.textPrimary, c.borderSubtle);
    return Semantics(
      selected: widget.selected,
      button: true,
      enabled: enabled,
      child: GestureDetector(
        onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: () => setState(() => _pressed = false),
        onTap: enabled
            ? () {
                SqFeedback.tap();
                widget.onTap!();
              }
            : null,
        child: AnimatedScale(
          scale: _pressed && !context.reduceMotion ? 0.95 : 1,
          duration: SqMotion.press,
          child: AnimatedContainer(
            duration: SqMotion.tab,
            curve: Curves.easeOutCubic,
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: border ?? bg, width: 1.5),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.icon != null) ...[
                  SqIcon(widget.icon!, size: 20, color: fg),
                  const SizedBox(width: 4),
                ],
                AnimatedDefaultTextStyle(
                  duration: SqMotion.tab,
                  style: context.sqType.bodyM.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w700,
                    height: 1,
                  ),
                  child: Text(widget.label),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum SqTagKind { volt, moss, ember, outline, ink, sky }

/// Tag paralelogramo (Figma `tag`): 22 alto, Barlow Black Italic 13.
class SqTag extends StatelessWidget {
  const SqTag(this.label, {super.key, this.kind = SqTagKind.volt});

  final String label;
  final SqTagKind kind;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final (Color bg, Color fg) = switch (kind) {
      SqTagKind.volt => (c.accent, c.textOnAccent),
      SqTagKind.moss => (SqPalette.moss700, SqPalette.volt300),
      SqTagKind.ember => (c.ember, c.textOnAccent),
      SqTagKind.outline => (Colors.transparent, c.accent),
      SqTagKind.ink => (c.bgRaised, c.textSecondary),
      SqTagKind.sky => (c.sky, c.textOnAccent),
    };
    return Container(
      height: 22,
      padding: const EdgeInsets.only(left: 9, right: 9),
      alignment: Alignment.center,
      decoration: ShapeDecoration(
        color: bg,
        shape: SqSkewBorder(
          side: kind == SqTagKind.outline
              ? BorderSide(color: c.accent, width: 1.5)
              : BorderSide.none,
        ),
      ),
      child: Text(
        label.toUpperCase(),
        style: context.sqType.title.copyWith(
          fontSize: 13,
          letterSpacing: 0.8,
          color: fg,
          height: 1,
        ),
      ),
    );
  }
}
