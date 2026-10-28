import 'package:flutter/material.dart';

import 'sqwat_colors.dart';
import 'sqwat_tokens.dart';
import 'sqwat_type.dart';

export 'sqwat_colors.dart';
export 'sqwat_tokens.dart';
export 'sqwat_type.dart';

/// Atajos: `context.sq` (colores) y `context.sqType` (tipografía).
extension SqThemeX on BuildContext {
  SqwatColors get sq => Theme.of(this).extension<SqwatColors>()!;
  SqwatType get sqType => Theme.of(this).extension<SqwatType>()!;

  /// "Reducir movimiento" del sistema: si está activo, sin animaciones decorativas.
  bool get reduceMotion => MediaQuery.maybeDisableAnimationsOf(this) ?? false;
}

/// Transición de página SQWAT: entra deslizando 24 px desde la derecha con fundido
/// (docs/04 §4: 250 ms, ease-out). Con "reducir movimiento" solo fundido.
class SqPageTransitionsBuilder extends PageTransitionsBuilder {
  const SqPageTransitionsBuilder();

  @override
  Duration get transitionDuration => const Duration(milliseconds: 280);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
    final fade = FadeTransition(opacity: curved, child: child);
    if (context.reduceMotion) return fade;
    return SlideTransition(
      position: Tween(begin: const Offset(0.08, 0), end: Offset.zero).animate(curved),
      child: FadeTransition(
        opacity: Tween<double>(
          begin: 1,
          end: 0.6,
        ).animate(CurvedAnimation(parent: secondaryAnimation, curve: Curves.easeOut)),
        child: fade,
      ),
    );
  }
}

abstract final class SqwatTheme {
  /// Tema oscuro (por defecto). Sin sombras: la profundidad son capas de color.
  static ThemeData get dark => build(SqwatColors.dark);
  static ThemeData get light => build(SqwatColors.light);

  /// Construye el tema para unos colores (oscuro o claro, con su acento).
  static ThemeData build(SqwatColors c) {
    final isLight = c.isLight;
    final type = SqwatType.fromColor(c.textPrimary);
    final base = ThemeData(
      useMaterial3: true,
      brightness: isLight ? Brightness.light : Brightness.dark,
      fontFamily: SqwatType.body,
    );
    return base.copyWith(
      scaffoldBackgroundColor: c.bgBase,
      colorScheme: (isLight ? ColorScheme.light : ColorScheme.dark)(
        primary: c.accent,
        onPrimary: c.textOnAccent,
        secondary: SqPalette.moss700,
        onSecondary: c.textPrimary,
        surface: c.bgSurface,
        onSurface: c.textPrimary,
        error: c.danger,
        outline: c.borderSubtle,
      ),
      textTheme: base.textTheme
          .apply(bodyColor: c.textPrimary, displayColor: c.textPrimary)
          .copyWith(
            displayLarge: type.displayXl,
            displayMedium: type.displayL,
            displaySmall: type.displayM,
            headlineMedium: type.title,
            bodyLarge: type.bodyL,
            bodyMedium: type.bodyM,
            labelLarge: type.label,
          ),
      cardTheme: CardThemeData(
        color: c.bgSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(SqRadius.lg)),
      ),
      dialogTheme: DialogThemeData(backgroundColor: c.bgElevated, elevation: 0),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.bgElevated,
        modalBarrierColor: Colors.black.withValues(alpha: isLight ? 0.35 : 0.6),
        elevation: 0,
      ),
      dividerTheme: DividerThemeData(color: c.borderSubtle, thickness: 1),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: SqPageTransitionsBuilder(),
          TargetPlatform.iOS: SqPageTransitionsBuilder(),
          TargetPlatform.linux: SqPageTransitionsBuilder(),
          TargetPlatform.windows: SqPageTransitionsBuilder(),
        },
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: c.bgRaised,
        contentTextStyle: type.bodyM.copyWith(color: c.textPrimary, fontWeight: FontWeight.w600),
        actionTextColor: c.accent,
        insetPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(SqRadius.lg),
          side: BorderSide(color: c.borderStrong),
        ),
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.bgElevated,
        hintStyle: type.bodyM.copyWith(color: c.textMuted),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        // Figma 02_inputs: 56 alto, radio 12, borde 2 (ink-600 → volt al enfocar).
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SqRadius.md),
          borderSide: BorderSide(color: c.borderSubtle, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SqRadius.md),
          borderSide: BorderSide(color: c.borderSubtle, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SqRadius.md),
          borderSide: BorderSide(color: c.accent, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SqRadius.md),
          borderSide: BorderSide(color: c.danger, width: 2),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? c.textOnAccent : c.textSecondary,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? c.accent : c.bgRaised,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? c.accent : c.borderStrong,
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.accent,
        selectionColor: c.accent.withValues(alpha: 0.3),
        selectionHandleColor: c.accent,
      ),
      extensions: [c, type],
    );
  }
}
