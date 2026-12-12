import 'package:flutter/material.dart';
import 'package:notice101/app/theme/app_spacing.dart';

/// Brand palette from the brief. Widgets never use these directly:
/// they read colours from `context.colors` (the ColorScheme).
abstract final class AppPalette {
  static const brand = Color(0xFF0891B2);
  static const brandTint = Color(0xFFE6F6FA);
  static const ink = Color(0xFF0F2530);
  static const danger = Color(0xFFE5484D);
}

abstract final class AppTheme {
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(seedColor: AppPalette.brand).copyWith(
      primary: AppPalette.brand,
      onPrimary: Colors.white,
      primaryContainer: AppPalette.brandTint,
      onPrimaryContainer: AppPalette.ink,
      surface: Colors.white,
      onSurface: AppPalette.ink,
      error: AppPalette.danger,
      onError: Colors.white,
    );
    return _build(scheme);
  }

  static ThemeData dark() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.brand,
          brightness: Brightness.dark,
        ).copyWith(
          primary: const Color(0xFF4CC3DD),
          onPrimary: AppPalette.ink,
          primaryContainer: const Color(0xFF14404F),
          onPrimaryContainer: AppPalette.brandTint,
          surface: AppPalette.ink,
          onSurface: const Color(0xFFE3EEF2),
          surfaceContainerHighest: const Color(0xFF22414F),
          outline: const Color(0xFF5B7682),
          outlineVariant: const Color(0xFF2A4755),
          error: AppPalette.danger,
          onError: Colors.white,
        );
    return _build(scheme);
  }

  static ThemeData _build(ColorScheme scheme) {
    const spacing = AppSpacing.regular;
    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      extensions: const [spacing],
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: scheme.onSurface,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        actionTextColor: scheme.inversePrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radius),
        ),
      ),
    );
  }
}

/// Short helpers so widgets can write `context.colors.primary`
/// instead of `Theme.of(context).colorScheme.primary`.
extension ThemeContext on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  AppSpacing get spacing =>
      Theme.of(this).extension<AppSpacing>() ?? AppSpacing.regular;
}
