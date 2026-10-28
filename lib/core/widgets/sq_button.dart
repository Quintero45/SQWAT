import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import '../feedback/sq_feedback.dart';
import 'sq_icon.dart';

enum SqButtonVariant { primary, secondary, ghost, danger }

enum SqButtonSize {
  l(56),
  ml(52),
  m(48),
  s(40);

  const SqButtonSize(this.height);
  final double height;
}

/// Botón del sistema de diseño (Figma, hoja 01).
///
/// Radio 14 · etiqueta Barlow Condensed Black Italic 20 · el primario lleva una
/// franja diagonal oscura (12 %) en el extremo derecho. `onPressed == null` =
/// deshabilitado (fondo ink-800, texto apagado, borde ink-600).
class SqButton extends StatefulWidget {
  const SqButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.variant = SqButtonVariant.primary,
    this.size = SqButtonSize.l,
    this.icon,
    this.loading = false,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final SqButtonVariant variant;
  final SqButtonSize size;

  /// Nombre de un [SqIcons].
  final String? icon;
  final bool loading;
  final bool expand;

  @override
  State<SqButton> createState() => _SqButtonState();
}

class _SqButtonState extends State<SqButton> {
  bool _pressed = false;

  bool get _enabled => widget.onPressed != null && !widget.loading;

  void _set(bool v) {
    if (_pressed != v) setState(() => _pressed = v);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final disabled = widget.onPressed == null;
    var (Color bg, Color fg, Color? border) = switch (widget.variant) {
      SqButtonVariant.primary => (_pressed ? c.accentPressed : c.accent, c.textOnAccent, null),
      SqButtonVariant.secondary => (
        _pressed ? c.borderSubtle : c.bgRaised,
        c.textPrimary,
        c.borderStrong,
      ),
      SqButtonVariant.ghost => (_pressed ? c.bgBrand : Colors.transparent, c.accent, c.accent),
      SqButtonVariant.danger => (
        _pressed ? const Color(0xFFC83C4A) : c.danger,
        c.textOnAccent,
        null,
      ),
    };
    if (disabled) {
      (bg, fg, border) = widget.variant == SqButtonVariant.ghost
          ? (Colors.transparent, c.textMuted, c.borderSubtle)
          : (c.bgElevated, c.textMuted, c.borderSubtle);
    }
    final small = widget.size == SqButtonSize.s;
    final child = widget.loading
        ? SizedBox.square(
            dimension: 22,
            child: CircularProgressIndicator(strokeWidth: 2.5, color: fg),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                SqIcon(widget.icon!, size: small ? 18 : 22, color: fg),
                const SizedBox(width: SqSpace.s),
              ],
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    widget.label.toUpperCase(),
                    maxLines: 1,
                    style: context.sqType.button.copyWith(color: fg, fontSize: small ? 17 : 20),
                  ),
                ),
              ),
            ],
          );

    return Semantics(
      button: true,
      enabled: _enabled,
      label: widget.label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: _enabled ? (_) => _set(true) : null,
        onTapUp: _enabled ? (_) => _set(false) : null,
        onTapCancel: () => _set(false),
        onTap: _enabled
            ? () {
                // CTA principal (Volt): clic + vibración; el resto solo vibra.
                widget.variant == SqButtonVariant.primary ? SqFeedback.cta() : SqFeedback.tap();
                widget.onPressed!();
              }
            : null,
        // Escala 0,97 al pulsar (80 ms) — docs/04 §4.
        child: AnimatedScale(
          scale: _pressed && !context.reduceMotion ? 0.97 : 1,
          duration: SqMotion.press,
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: SqMotion.press,
            height: widget.size.height,
            width: widget.expand ? double.infinity : null,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(14),
              border: border == null ? null : Border.all(color: border, width: 2),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (widget.variant == SqButtonVariant.primary && !disabled)
                    Positioned.fill(child: CustomPaint(painter: _Sheen(c.textOnAccent))),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: small ? SqSpace.l : SqSpace.xl),
                    child: child,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Franja diagonal del botón primario (polígono de Figma, opacidad 0,12).
class _Sheen extends CustomPainter {
  const _Sheen(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width;
    final h = s.height;
    final p = Path()
      ..moveTo(w - 34, 0)
      ..lineTo(w - 14, 0)
      ..lineTo(w, 14)
      ..lineTo(w, h - 14)
      ..lineTo(w - 14, h)
      ..lineTo(w - 54, h)
      ..close();
    canvas.drawPath(p, Paint()..color = color.withValues(alpha: 0.12));
  }

  @override
  bool shouldRepaint(_Sheen old) => old.color != color;
}

/// Botón redondo de icono (Figma `iconbtn`): 48 px (44 en barras superiores).
class SqIconButton extends StatefulWidget {
  const SqIconButton({
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    super.key,
    this.size = 48,
    this.selected = false,
  });

  final String icon;
  final VoidCallback? onPressed;
  final String tooltip;
  final double size;
  final bool selected;

  @override
  State<SqIconButton> createState() => _SqIconButtonState();
}

class _SqIconButtonState extends State<SqIconButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final enabled = widget.onPressed != null;
    final (Color bg, Color fg) = !enabled
        ? (c.bgElevated, c.textMuted)
        : widget.selected
        ? (c.accent, c.textOnAccent)
        : _pressed
        ? (c.borderSubtle, c.accent)
        : (c.bgRaised, c.textPrimary);
    return Tooltip(
      message: widget.tooltip,
      child: Semantics(
        button: true,
        label: widget.tooltip,
        excludeSemantics: true,
        child: GestureDetector(
          onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
          onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
          onTapCancel: () => setState(() => _pressed = false),
          onTap: enabled
              ? () {
                  SqFeedback.tap();
                  widget.onPressed!();
                }
              : null,
          child: AnimatedScale(
            scale: _pressed && !context.reduceMotion ? 0.92 : 1,
            duration: SqMotion.press,
            child: AnimatedContainer(
              duration: SqMotion.press,
              width: widget.size,
              height: widget.size,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
              child: SqIcon(widget.icon, color: fg),
            ),
          ),
        ),
      ),
    );
  }
}
