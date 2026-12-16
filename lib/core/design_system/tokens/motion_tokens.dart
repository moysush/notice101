import 'package:flutter/animation.dart';

/// Tier 1 - primitive motion and opacity tokens.
/// Only the theme layer may import this.
abstract final class DurationTokens {
  static const ms200 = Duration(milliseconds: 200);
  static const ms900 = Duration(milliseconds: 900);
  static const s4 = Duration(seconds: 4);
  static const s6 = Duration(seconds: 6);
}

abstract final class CurveTokens {
  static const easeOut = Curves.easeOut;
}

abstract final class OpacityTokens {
  static const double opacity45 = 0.45;
  static const double opacity85 = 0.85;
  static const double opacity100 = 1;
}
