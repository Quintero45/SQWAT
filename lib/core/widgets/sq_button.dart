import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';

enum SqButtonVariant { primary, secondary, ghost, danger }

enum SqButtonSize {
  l(56),
  m(48),
  s(36);

  const SqButtonSize(this.height);
  final double height;
}

/// Botón del sistema de diseño (hoja 01).
///
/// Aprenderás: un widget reutilizable recibe "variantes" por parámetro en vez
/// de copiar estilos en cada pantalla. `onPressed == null` = deshabilitado.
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
  final IconData? icon;
  final bool loading;
  final bool expand;

  @override
  State<SqButton> createState() => _SqButtonState();
}

class _SqButtonState extends State<SqButton> {
  bool _pressed = false;

  bool get _enabled => widget.onPressed != null && !widget.loading;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final (Color bg, Color fg, Color? border) = switch (widget.variant) {
      SqButtonVariant.primary => (_pressed ? c.accentPressed : c.accent, c.textOnAccent, null),
      SqButtonVariant.secondary => (c.bgRaised, c.textPrimary, c.borderSubtle),
      SqButtonVariant.ghost => (Colors.transparent, c.accent, null),
      SqButtonVariant.danger => (c.danger, c.textOnAccent, null),
    };
    final label = Text(
      widget.label.toUpperCase(),
      style: context.sqType.label.copyWith(
        color: fg,
        fontSize: widget.size == SqButtonSize.s ? 13 : 16,
      ),
    );
    final child = widget.loading
        ? SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2.5, color: fg),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, color: fg, size: 20),
                const SizedBox(width: SqSpace.s),
              ],
              label,
            ],
          );

    return Semantics(
      button: true,
      enabled: _enabled,
      label: widget.label,
      excludeSemantics: true,
      child: GestureDetector(
        onTapDown: _enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: _enabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: () => setState(() => _pressed = false),
        onTap: _enabled ? widget.onPressed : null,
        // Escala 0,97 al pulsar (80 ms) — docs/04 §4.
        child: AnimatedScale(
          scale: _pressed ? 0.97 : 1,
          duration: SqMotion.press,
          curve: Curves.easeOut,
          child: Opacity(
            opacity: widget.onPressed == null ? 0.4 : 1,
            child: Container(
              height: widget.size.height,
              width: widget.expand ? double.infinity : null,
              padding: const EdgeInsets.symmetric(horizontal: SqSpace.xl),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(
                  widget.size == SqButtonSize.l ? SqRadius.xl : SqRadius.md,
                ),
                border: border == null ? null : Border.all(color: border),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
