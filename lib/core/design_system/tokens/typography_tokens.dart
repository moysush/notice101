import 'dart:ui' show FontWeight;

/// Tier 1 - primitive typography tokens. Font sizes otherwise come from the
/// Material 3 type scale. Only the theme layer may import this.
abstract final class FontWeightTokens {
  static const regular = FontWeight.w400;
  static const medium = FontWeight.w500;
  static const bold = FontWeight.w700;
}

abstract final class FontSizeTokens {
  static const double size20 = 20;
}
