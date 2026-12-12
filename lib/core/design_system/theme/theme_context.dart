import 'package:flutter/material.dart';
import 'package:notice101/core/design_system/theme/app_colors.dart';
import 'package:notice101/core/design_system/theme/app_metrics.dart';
import 'package:notice101/core/design_system/theme/app_text_styles.dart';

/// Tier 3 entry point: how widgets read the design system.
///
/// ```dart
/// color: context.colors.brandSubtle,
/// padding: EdgeInsets.all(context.spacing.md),
/// style: context.textStyles.cardTitleUnread,
/// ```
extension DesignSystemContext on BuildContext {
  AppColors get colors =>
      Theme.of(this).extension<AppColors>() ?? AppColors.light;

  AppTextStyles get textStyles =>
      Theme.of(this).extension<AppTextStyles>() ??
      AppTextStyles.from(Theme.of(this).textTheme, colors);

  AppMetrics get metrics =>
      Theme.of(this).extension<AppMetrics>() ?? AppMetrics.standard;

  AppSpacing get spacing => metrics.spacing;
  AppRadius get radius => metrics.radius;
  AppSizes get sizes => metrics.size;
  AppMotion get motion => metrics.motion;
  AppOpacity get opacity => metrics.opacity;
}
