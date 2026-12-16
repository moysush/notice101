import 'package:flutter/material.dart';
import 'package:notice101/core/design_system/tokens/color_tokens.dart';

/// Tier 2 - semantic colour roles. Each role says *what it is for*
/// (e.g. `brandSubtle` = soft brand background), and maps to a primitive
/// token per theme. Widgets read these with `context.colors`.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.surface,
    required this.textPrimary,
    required this.textSecondary,
    required this.brand,
    required this.onBrand,
    required this.brandSubtle,
    required this.onBrandSubtle,
    required this.mutedSubtle,
    required this.onMutedSubtle,
    required this.borderStrong,
    required this.borderSubtle,
    required this.skeleton,
    required this.danger,
    required this.onDanger,
    required this.dangerSubtle,
    required this.onDangerSubtle,
    required this.snackbarSurface,
    required this.onSnackbar,
    required this.snackbarAction,
  });

  static const light = AppColors(
    surface: ColorTokens.white,
    textPrimary: ColorTokens.ink950,
    textSecondary: ColorTokens.gray600,
    brand: ColorTokens.cyan600,
    onBrand: ColorTokens.white,
    brandSubtle: ColorTokens.cyan50,
    onBrandSubtle: ColorTokens.ink950,
    mutedSubtle: ColorTokens.gray100,
    onMutedSubtle: ColorTokens.gray600,
    borderStrong: ColorTokens.gray400,
    borderSubtle: ColorTokens.gray200,
    skeleton: ColorTokens.gray100,
    danger: ColorTokens.red500,
    onDanger: ColorTokens.white,
    dangerSubtle: ColorTokens.red50,
    onDangerSubtle: ColorTokens.red500,
    snackbarSurface: ColorTokens.ink950,
    onSnackbar: ColorTokens.mist100,
    snackbarAction: ColorTokens.cyan300,
  );

  static const dark = AppColors(
    surface: ColorTokens.ink950,
    textPrimary: ColorTokens.mist100,
    textSecondary: ColorTokens.mist300,
    brand: ColorTokens.cyan300,
    onBrand: ColorTokens.ink950,
    brandSubtle: ColorTokens.cyan900,
    onBrandSubtle: ColorTokens.cyan50,
    mutedSubtle: ColorTokens.ink800,
    onMutedSubtle: ColorTokens.mist300,
    borderStrong: ColorTokens.ink500,
    borderSubtle: ColorTokens.ink700,
    skeleton: ColorTokens.ink800,
    danger: ColorTokens.red500,
    onDanger: ColorTokens.white,
    dangerSubtle: ColorTokens.red900,
    onDangerSubtle: ColorTokens.red200,
    snackbarSurface: ColorTokens.ink800,
    onSnackbar: ColorTokens.mist100,
    snackbarAction: ColorTokens.cyan300,
  );

  /// Page and card background.
  final Color surface;
  final Color textPrimary;
  final Color textSecondary;

  /// Main accent: selected chip, "New" label, badge.
  final Color brand;
  final Color onBrand;

  /// Soft accent background: unread icon tile, empty-state circle.
  final Color brandSubtle;
  final Color onBrandSubtle;

  /// Quiet background: read icon tile.
  final Color mutedSubtle;
  final Color onMutedSubtle;

  /// Border of unread cards and unselected chips.
  final Color borderStrong;

  /// Border of read cards, dividers.
  final Color borderSubtle;
  final Color skeleton;
  final Color danger;
  final Color onDanger;

  /// Soft error background: error-state circle.
  final Color dangerSubtle;
  final Color onDangerSubtle;

  /// Snackbar background and text, kept dark in both themes.
  final Color snackbarSurface;
  final Color onSnackbar;
  final Color snackbarAction;

  @override
  AppColors copyWith({
    Color? surface,
    Color? textPrimary,
    Color? textSecondary,
    Color? brand,
    Color? onBrand,
    Color? brandSubtle,
    Color? onBrandSubtle,
    Color? mutedSubtle,
    Color? onMutedSubtle,
    Color? borderStrong,
    Color? borderSubtle,
    Color? skeleton,
    Color? danger,
    Color? onDanger,
    Color? dangerSubtle,
    Color? onDangerSubtle,
    Color? snackbarSurface,
    Color? onSnackbar,
    Color? snackbarAction,
  }) {
    return AppColors(
      surface: surface ?? this.surface,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      brand: brand ?? this.brand,
      onBrand: onBrand ?? this.onBrand,
      brandSubtle: brandSubtle ?? this.brandSubtle,
      onBrandSubtle: onBrandSubtle ?? this.onBrandSubtle,
      mutedSubtle: mutedSubtle ?? this.mutedSubtle,
      onMutedSubtle: onMutedSubtle ?? this.onMutedSubtle,
      borderStrong: borderStrong ?? this.borderStrong,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      skeleton: skeleton ?? this.skeleton,
      danger: danger ?? this.danger,
      onDanger: onDanger ?? this.onDanger,
      dangerSubtle: dangerSubtle ?? this.dangerSubtle,
      onDangerSubtle: onDangerSubtle ?? this.onDangerSubtle,
      snackbarSurface: snackbarSurface ?? this.snackbarSurface,
      onSnackbar: onSnackbar ?? this.onSnackbar,
      snackbarAction: snackbarAction ?? this.snackbarAction,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      surface: mix(surface, other.surface),
      textPrimary: mix(textPrimary, other.textPrimary),
      textSecondary: mix(textSecondary, other.textSecondary),
      brand: mix(brand, other.brand),
      onBrand: mix(onBrand, other.onBrand),
      brandSubtle: mix(brandSubtle, other.brandSubtle),
      onBrandSubtle: mix(onBrandSubtle, other.onBrandSubtle),
      mutedSubtle: mix(mutedSubtle, other.mutedSubtle),
      onMutedSubtle: mix(onMutedSubtle, other.onMutedSubtle),
      borderStrong: mix(borderStrong, other.borderStrong),
      borderSubtle: mix(borderSubtle, other.borderSubtle),
      skeleton: mix(skeleton, other.skeleton),
      danger: mix(danger, other.danger),
      onDanger: mix(onDanger, other.onDanger),
      dangerSubtle: mix(dangerSubtle, other.dangerSubtle),
      onDangerSubtle: mix(onDangerSubtle, other.onDangerSubtle),
      snackbarSurface: mix(snackbarSurface, other.snackbarSurface),
      onSnackbar: mix(onSnackbar, other.onSnackbar),
      snackbarAction: mix(snackbarAction, other.snackbarAction),
    );
  }
}
