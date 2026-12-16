import 'package:flutter/material.dart';
import 'package:notice101/core/design_system/theme/app_colors.dart';
import 'package:notice101/core/design_system/theme/app_metrics.dart';
import 'package:notice101/core/design_system/theme/app_text_styles.dart';
import 'package:notice101/core/design_system/tokens/color_tokens.dart';

/// Builds ThemeData from the semantic roles.
///
/// The Material ColorScheme is filled from the same roles, so built-in
/// widgets (chips, buttons, snackbars, switches) match our own widgets.
abstract final class AppTheme {
  static ThemeData light() => _build(AppColors.light, Brightness.light);

  static ThemeData dark() => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors colors, Brightness brightness) {
    const metrics = AppMetrics.standard;

    final scheme =
        ColorScheme.fromSeed(
          seedColor: colors.brand,
          brightness: brightness,
        ).copyWith(
          primary: colors.brand,
          onPrimary: colors.onBrand,
          primaryContainer: colors.brandSubtle,
          onPrimaryContainer: colors.onBrandSubtle,
          surface: colors.surface,
          onSurface: colors.textPrimary,
          onSurfaceVariant: colors.textSecondary,
          surfaceContainerHighest: colors.mutedSubtle,
          outline: colors.borderStrong,
          outlineVariant: colors.borderSubtle,
          error: colors.danger,
          onError: colors.onDanger,
          errorContainer: colors.dangerSubtle,
          onErrorContainer: colors.onDangerSubtle,
          inversePrimary: colors.snackbarAction,
        );

    final base = ThemeData(
      colorScheme: scheme,
      fontFamily: 'Inter',
      fontFamilyFallback: const ['HindSiliguri'],
    );
    final textStyles = AppTextStyles.from(base.textTheme, colors);
    final controlHeight = metrics.size.controlHeight;

    return base.copyWith(
      scaffoldBackgroundColor: colors.surface,
      extensions: [colors, textStyles, metrics],
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface,
        modalBackgroundColor: colors.surface,
        surfaceTintColor: ColorTokens.transparent,
      ),
      chipTheme: ChipThemeData(
        labelPadding: EdgeInsets.symmetric(vertical: metrics.spacing.xs),
        padding: EdgeInsets.symmetric(horizontal: metrics.spacing.md),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStatePropertyAll(Size(0, controlHeight)),
          padding: WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: metrics.spacing.xl),
          ),
          tapTargetSize: MaterialTapTargetSize.padded,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStatePropertyAll(Size(0, controlHeight)),
          padding: WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: metrics.spacing.md),
          ),
          tapTargetSize: MaterialTapTargetSize.padded,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.surface,
        foregroundColor: colors.textPrimary,
        surfaceTintColor: ColorTokens.transparent,
        centerTitle: false,
        titleTextStyle: textStyles.screenTitle,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colors.snackbarSurface,
        contentTextStyle: textStyles.cardBody.copyWith(
          color: colors.onSnackbar,
        ),
        actionTextColor: colors.snackbarAction,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(metrics.radius.md),
        ),
      ),
    );
  }
}
