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
}

abstract final class SqwatTheme {
  /// Tema oscuro (por defecto). Sin sombras: la profundidad son capas de color.
  static ThemeData get dark {
    const c = SqwatColors.dark;
    final type = SqwatType.fromColor(c.textPrimary);
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: SqwatType.body,
    );
    return base.copyWith(
      scaffoldBackgroundColor: c.bgBase,
      colorScheme: ColorScheme.dark(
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
        modalBarrierColor: Colors.black.withValues(alpha: 0.6),
        elevation: 0,
      ),
      dividerTheme: DividerThemeData(color: c.borderSubtle, thickness: 1),
      extensions: [c, type],
    );
  }
}
