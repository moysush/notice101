import 'package:flutter/material.dart';
import 'package:notice101/core/design_system/theme/app_colors.dart';
import 'package:notice101/core/design_system/tokens/typography_tokens.dart';

/// Tier 2 - semantic text styles. Widgets pick a role
/// (`context.textStyles.cardTitleUnread`) instead of building styles.
@immutable
class AppTextStyles extends ThemeExtension<AppTextStyles> {
  const AppTextStyles({
    required this.screenTitle,
    required this.cardTitleUnread,
    required this.cardTitleRead,
    required this.cardMeta,
    required this.cardBody,
    required this.statusLabel,
    required this.chipLabel,
    required this.badge,
    required this.stateTitle,
    required this.stateMessage,
    required this.sectionTitle,
    required this.caption,
  });

  /// Builds every role from the Material 3 type scale and the colour roles.
  factory AppTextStyles.from(TextTheme base, AppColors colors) {
    return AppTextStyles(
      screenTitle: base.titleLarge!.copyWith(
        fontSize: FontSizeTokens.size20,
        fontWeight: FontWeightTokens.bold,
        color: colors.textPrimary,
      ),
      cardTitleUnread: base.titleSmall!.copyWith(
        fontWeight: FontWeightTokens.bold,
        color: colors.textPrimary,
      ),
      cardTitleRead: base.titleSmall!.copyWith(
        fontWeight: FontWeightTokens.medium,
        color: colors.textPrimary,
      ),
      cardMeta: base.bodySmall!.copyWith(color: colors.textSecondary),
      cardBody: base.bodyMedium!.copyWith(color: colors.textPrimary),
      statusLabel: base.labelMedium!.copyWith(
        fontWeight: FontWeightTokens.bold,
        color: colors.brand,
      ),
      chipLabel: base.labelLarge!.copyWith(
        fontWeight: FontWeightTokens.medium,
      ),
      badge: base.labelSmall!.copyWith(fontWeight: FontWeightTokens.bold),
      stateTitle: base.titleMedium!.copyWith(
        fontWeight: FontWeightTokens.bold,
        color: colors.textPrimary,
      ),
      stateMessage: base.bodyMedium!.copyWith(color: colors.textSecondary),
      sectionTitle: base.titleMedium!.copyWith(
        fontWeight: FontWeightTokens.regular,
        color: colors.textPrimary,
      ),
      caption: base.bodySmall!.copyWith(color: colors.textSecondary),
    );
  }

  final TextStyle screenTitle;
  final TextStyle cardTitleUnread;
  final TextStyle cardTitleRead;
  final TextStyle cardMeta;
  final TextStyle cardBody;

  /// Small status word next to a card, e.g. "New".
  final TextStyle statusLabel;

  /// Chip text. Colour is set by the chip (selected or not).
  final TextStyle chipLabel;

  /// Number inside a count badge. Colour is set by the badge.
  final TextStyle badge;
  final TextStyle stateTitle;
  final TextStyle stateMessage;
  final TextStyle sectionTitle;
  final TextStyle caption;

  @override
  AppTextStyles copyWith({
    TextStyle? screenTitle,
    TextStyle? cardTitleUnread,
    TextStyle? cardTitleRead,
    TextStyle? cardMeta,
    TextStyle? cardBody,
    TextStyle? statusLabel,
    TextStyle? chipLabel,
    TextStyle? badge,
    TextStyle? stateTitle,
    TextStyle? stateMessage,
    TextStyle? sectionTitle,
    TextStyle? caption,
  }) {
    return AppTextStyles(
      screenTitle: screenTitle ?? this.screenTitle,
      cardTitleUnread: cardTitleUnread ?? this.cardTitleUnread,
      cardTitleRead: cardTitleRead ?? this.cardTitleRead,
      cardMeta: cardMeta ?? this.cardMeta,
      cardBody: cardBody ?? this.cardBody,
      statusLabel: statusLabel ?? this.statusLabel,
      chipLabel: chipLabel ?? this.chipLabel,
      badge: badge ?? this.badge,
      stateTitle: stateTitle ?? this.stateTitle,
      stateMessage: stateMessage ?? this.stateMessage,
      sectionTitle: sectionTitle ?? this.sectionTitle,
      caption: caption ?? this.caption,
    );
  }

  @override
  AppTextStyles lerp(ThemeExtension<AppTextStyles>? other, double t) {
    if (other is! AppTextStyles) return this;
    TextStyle mix(TextStyle a, TextStyle b) => TextStyle.lerp(a, b, t)!;
    return AppTextStyles(
      screenTitle: mix(screenTitle, other.screenTitle),
      cardTitleUnread: mix(cardTitleUnread, other.cardTitleUnread),
      cardTitleRead: mix(cardTitleRead, other.cardTitleRead),
      cardMeta: mix(cardMeta, other.cardMeta),
      cardBody: mix(cardBody, other.cardBody),
      statusLabel: mix(statusLabel, other.statusLabel),
      chipLabel: mix(chipLabel, other.chipLabel),
      badge: mix(badge, other.badge),
      stateTitle: mix(stateTitle, other.stateTitle),
      stateMessage: mix(stateMessage, other.stateMessage),
      sectionTitle: mix(sectionTitle, other.sectionTitle),
      caption: mix(caption, other.caption),
    );
  }
}
