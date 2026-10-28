import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import '../feedback/sq_feedback.dart';
import 'sq_icon.dart';

/// Buscador píldora (Figma `Search`): 48 alto, radio 24, lupa; borde Volt 2 al enfocar.
class SqSearchField extends StatefulWidget {
  const SqSearchField({
    required this.hint,
    required this.onChanged,
    super.key,
    this.controller,
    this.fieldKey,
  });

  final String hint;
  final ValueChanged<String> onChanged;
  final TextEditingController? controller;
  final Key? fieldKey;

  @override
  State<SqSearchField> createState() => _SqSearchFieldState();
}

class _SqSearchFieldState extends State<SqSearchField> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final on = _focus.hasFocus;
    return AnimatedContainer(
      duration: SqMotion.tab,
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: on ? c.accent : c.borderSubtle, width: on ? 2 : 1),
      ),
      child: Row(
        children: [
          SqIcon(SqIcons.buscar, color: on ? c.accent : c.textSecondary),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              key: widget.fieldKey,
              controller: widget.controller,
              focusNode: _focus,
              onChanged: widget.onChanged,
              textInputAction: TextInputAction.search,
              style: context.sqType.bodyM.copyWith(fontWeight: FontWeight.w600),
              decoration: InputDecoration(
                hintText: widget.hint,
                isCollapsed: true,
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Control segmentado (Figma `segmented`): 44 alto, radio 12; selección Volt que se desliza.
class SqSegmented<T> extends StatelessWidget {
  const SqSegmented({
    required this.options,
    required this.selected,
    required this.onChanged,
    required this.labelOf,
    super.key,
    this.width,
  });

  final List<T> options;
  final T selected;
  final ValueChanged<T> onChanged;
  final String Function(T) labelOf;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final idx = options.indexOf(selected);
    return Container(
      height: 44,
      width: width,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: c.borderSubtle),
      ),
      child: LayoutBuilder(
        builder: (context, box) {
          final w = box.maxWidth / options.length;
          return Stack(
            children: [
              AnimatedPositioned(
                duration: context.reduceMotion ? Duration.zero : SqMotion.tab,
                curve: Curves.easeOutCubic,
                left: idx < 0 ? 0 : idx * w,
                top: 0,
                bottom: 0,
                width: w,
                // Sin opción seleccionada (p. ej. preset "Personalizado") no hay pastilla.
                child: idx < 0
                    ? const SizedBox.shrink()
                    : DecoratedBox(
                        decoration: BoxDecoration(
                          color: c.accent,
                          borderRadius: BorderRadius.circular(9),
                        ),
                      ),
              ),
              Row(
                children: [
                  for (final o in options)
                    Expanded(
                      child: Semantics(
                        selected: o == selected,
                        button: true,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(9),
                          onTap: () {
                            if (o != selected) SqFeedback.tap();
                            onChanged(o);
                          },
                          child: Center(
                            child: AnimatedDefaultTextStyle(
                              duration: SqMotion.tab,
                              style: context.sqType.bodyM.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: o == selected ? c.textOnAccent : c.textSecondary,
                              ),
                              child: Text(labelOf(o)),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Interruptor (Figma `toggle`): 56×32, perilla 24; on Volt con perilla ink.
class SqToggle extends StatelessWidget {
  const SqToggle({required this.value, required this.onChanged, super.key, this.semanticLabel});

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final dis = onChanged == null;
    final bg = dis ? c.bgRaised : (value ? c.accent : c.borderStrong);
    final knob = dis ? c.textMuted : (value ? c.textOnAccent : c.textPrimary);
    final dur = context.reduceMotion ? Duration.zero : const Duration(milliseconds: 200);
    return Semantics(
      toggled: value,
      label: semanticLabel,
      enabled: !dis,
      child: GestureDetector(
        onTap: dis
            ? null
            : () {
                SqFeedback.tap();
                onChanged!(!value);
              },
        child: AnimatedContainer(
          duration: dur,
          width: 56,
          height: 32,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16)),
          child: AnimatedAlign(
            duration: dur,
            curve: Curves.easeOutBack,
            alignment: value ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(color: knob, shape: BoxShape.circle),
            ),
          ),
        ),
      ),
    );
  }
}

/// Casilla (Figma `check`): 26, radio 7; on Volt con check ink.
class SqCheckbox extends StatelessWidget {
  const SqCheckbox({required this.value, super.key, this.inverted = false});

  final bool value;

  /// Sobre fondo Volt (tarjeta seleccionada): caja ink con check Volt.
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return AnimatedContainer(
      duration: SqMotion.tab,
      width: 26,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: value ? (inverted ? c.textOnAccent : c.accent) : Colors.transparent,
        borderRadius: BorderRadius.circular(7),
        border: value ? null : Border.all(color: c.borderStrong, width: 2),
      ),
      child: AnimatedScale(
        scale: value ? 1 : 0,
        duration: context.reduceMotion ? Duration.zero : const Duration(milliseconds: 220),
        curve: Curves.easeOutBack,
        child: SqIcon(SqIcons.check, size: 20, color: inverted ? c.accent : c.textOnAccent),
      ),
    );
  }
}

/// Fila de ajuste (Figma `SettingRow`): 56 alto, icono Volt, texto Manrope 700 15, control.
class SqSettingRow extends StatelessWidget {
  const SqSettingRow({
    required this.icon,
    required this.label,
    super.key,
    this.trailing,
    this.onTap,
    this.value,
  });

  final String icon;
  final String label;
  final Widget? trailing;
  final VoidCallback? onTap;

  /// Texto Volt a la derecha (p. ej. "90 s").
  final String? value;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Material(
      color: c.bgElevated,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap == null
            ? null
            : () {
                SqFeedback.tap();
                onTap!();
              },
        borderRadius: BorderRadius.circular(14),
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: c.borderSubtle),
          ),
          child: Row(
            children: [
              SqIcon(icon, color: c.accent),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: context.sqType.bodyM.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              if (value != null)
                Text(
                  value!,
                  style: context.sqType.bodyM.copyWith(
                    fontWeight: FontWeight.w800,
                    color: c.accent,
                  ),
                ),
              ?trailing,
              if (trailing == null && value == null && onTap != null)
                SqIcon(SqIcons.chevron, color: c.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}

/// Título de sección en mayúsculas pequeñas (Figma: Manrope 800 12, tracking 1,5, bone-300).
class SqSectionLabel extends StatelessWidget {
  const SqSectionLabel(this.text, {super.key, this.trailing});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(
          text.toUpperCase(),
          style: context.sqType.caps.copyWith(
            fontSize: 12,
            letterSpacing: 1.5,
            color: context.sq.textSecondary,
          ),
        ),
      ),
      ?trailing,
    ],
  );
}
