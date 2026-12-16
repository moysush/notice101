import 'package:flutter/material.dart';
import 'package:notice101/core/design_system/tokens/dimension_tokens.dart';
import 'package:notice101/core/design_system/tokens/motion_tokens.dart';

/// Tier 2 - semantic spacing, radius, size, motion and opacity.
/// Widgets read these with `context.spacing`, `context.radius`,
/// `context.sizes`, `context.motion` and `context.opacity`.
@immutable
class AppMetrics extends ThemeExtension<AppMetrics> {
  const AppMetrics({
    required this.spacing,
    required this.radius,
    required this.size,
    required this.motion,
    required this.opacity,
  });

  static const standard = AppMetrics(
    spacing: AppSpacing(
      xxs: SpaceTokens.space2,
      xs: SpaceTokens.space4,
      sm: SpaceTokens.space8,
      md: SpaceTokens.space12,
      lg: SpaceTokens.space16,
      xl: SpaceTokens.space24,
    ),
    radius: AppRadius(
      xs: RadiusTokens.radius4,
      sm: RadiusTokens.radius8,
      md: RadiusTokens.radius12,
      pill: RadiusTokens.radiusFull,
    ),
    size: AppSizes(
      hairline: SizeTokens.size1,
      iconSm: SizeTokens.size18,
      iconMd: SizeTokens.size22,
      iconLg: SizeTokens.size32,
      iconTile: SizeTokens.size40,
      controlHeight: SizeTokens.size40,
      skeletonAvatar: SizeTokens.size48,
      skeletonLine: SizeTokens.size12,
      skeletonLineShort: SizeTokens.size10,
      skeletonLineShortFactor: 0.6,
      stateIllustration: SizeTokens.size72,
    ),
    motion: AppMotion(
      fast: DurationTokens.ms200,
      pulse: DurationTokens.ms900,
      curve: CurveTokens.easeOut,
      snackbar: DurationTokens.s4,
      snackbarRetry: DurationTokens.s6,
    ),
    opacity: AppOpacity(
      full: OpacityTokens.opacity100,
      readItem: OpacityTokens.opacity85,
      skeletonDim: OpacityTokens.opacity45,
    ),
  );

  final AppSpacing spacing;
  final AppRadius radius;
  final AppSizes size;
  final AppMotion motion;
  final AppOpacity opacity;

  @override
  AppMetrics copyWith({
    AppSpacing? spacing,
    AppRadius? radius,
    AppSizes? size,
    AppMotion? motion,
    AppOpacity? opacity,
  }) {
    return AppMetrics(
      spacing: spacing ?? this.spacing,
      radius: radius ?? this.radius,
      size: size ?? this.size,
      motion: motion ?? this.motion,
      opacity: opacity ?? this.opacity,
    );
  }

  /// Metrics are the same in light and dark mode, so there is nothing to
  /// animate between: switch halfway.
  @override
  AppMetrics lerp(ThemeExtension<AppMetrics>? other, double t) {
    if (other is! AppMetrics) return this;
    return t < 0.5 ? this : other;
  }
}

@immutable
class AppSpacing {
  const AppSpacing({
    required this.xxs,
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
  });

  final double xxs;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
}

@immutable
class AppRadius {
  const AppRadius({
    required this.xs,
    required this.sm,
    required this.md,
    required this.pill,
  });

  /// Skeleton lines.
  final double xs;

  /// Icon tiles.
  final double sm;

  /// Cards, snackbars.
  final double md;

  /// Fully rounded: badges.
  final double pill;
}

@immutable
class AppSizes {
  const AppSizes({
    required this.hairline,
    required this.iconSm,
    required this.iconMd,
    required this.iconLg,
    required this.iconTile,
    required this.controlHeight,
    required this.skeletonAvatar,
    required this.skeletonLine,
    required this.skeletonLineShort,
    required this.skeletonLineShortFactor,
    required this.stateIllustration,
  });

  /// Dividers.
  final double hairline;
  final double iconSm;
  final double iconMd;
  final double iconLg;

  /// The square behind a card's category icon.
  final double iconTile;

  /// Same visual height for buttons and chips; Material pads taps to 48.
  final double controlHeight;
  final double skeletonAvatar;
  final double skeletonLine;
  final double skeletonLineShort;

  /// Width of the short skeleton line, as a share of the row.
  final double skeletonLineShortFactor;

  /// The circle above empty and error messages.
  final double stateIllustration;
}

@immutable
class AppMotion {
  const AppMotion({
    required this.fast,
    required this.pulse,
    required this.curve,
    required this.snackbar,
    required this.snackbarRetry,
  });

  /// Expand/collapse, fade of read cards.
  final Duration fast;

  /// One beat of the skeleton pulse.
  final Duration pulse;
  final Curve curve;

  /// Brief success or info feedback.
  final Duration snackbar;

  /// Longer when the snackbar offers Retry, so there is time to tap it.
  final Duration snackbarRetry;
}

@immutable
class AppOpacity {
  const AppOpacity({
    required this.full,
    required this.readItem,
    required this.skeletonDim,
  });

  final double full;

  /// Read notices fade back to this.
  final double readItem;

  /// Lowest point of the skeleton pulse.
  final double skeletonDim;
}
