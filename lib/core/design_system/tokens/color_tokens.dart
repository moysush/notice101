import 'dart:ui' show Color;

/// Tier 1 - primitive colour tokens: raw values with no meaning attached.
///
/// Only files in `design_system/theme/` may import this. Widgets use the
/// semantic roles in `AppColors` (`context.colors`) instead.
abstract final class ColorTokens {
  // Brand cyan. #0891B2 and #E6F6FA come from the brief.
  static const cyan50 = Color(0xFFE6F6FA);
  static const cyan300 = Color(0xFF4CC3DD);
  static const cyan600 = Color(0xFF0891B2);
  static const cyan900 = Color(0xFF14404F);

  // Ink. #0F2530 comes from the brief; lighter steps are for dark mode.
  static const ink950 = Color(0xFF0F2530);
  static const ink800 = Color(0xFF22414F);
  static const ink700 = Color(0xFF2A4755);
  static const ink500 = Color(0xFF5B7682);

  // Neutrals.
  static const white = Color(0xFFFFFFFF);
  static const transparent = Color(0x00000000);
  static const gray100 = Color(0xFFE8EDF0);
  static const gray200 = Color(0xFFDDE3E7);
  static const gray400 = Color(0xFF9AA8B0);
  static const gray600 = Color(0xFF5E6E77);
  static const mist100 = Color(0xFFE3EEF2);
  static const mist300 = Color(0xFFA9BDC6);

  // Red. #E5484D comes from the brief.
  static const red50 = Color(0xFFFDECEC);
  static const red200 = Color(0xFFF5B3B5);
  static const red500 = Color(0xFFE5484D);
  static const red900 = Color(0xFF4A1416);
}
