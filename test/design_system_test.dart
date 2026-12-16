import 'package:flutter_test/flutter_test.dart';
import 'package:notice101/core/design_system/design_system.dart';

void main() {
  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    test('$name theme ships every design-system layer', () {
      expect(theme.extension<AppColors>(), isNotNull);
      expect(theme.extension<AppTextStyles>(), isNotNull);
      expect(theme.extension<AppMetrics>(), isNotNull);
    });

    test('$name theme keeps Material colours in sync with the roles', () {
      final colors = theme.extension<AppColors>()!;
      expect(theme.colorScheme.primary, colors.brand);
      expect(theme.colorScheme.surface, colors.surface);
      expect(theme.colorScheme.error, colors.danger);
      expect(theme.snackBarTheme.backgroundColor, colors.snackbarSurface);
      expect(theme.snackBarTheme.actionTextColor, colors.snackbarAction);
      expect(
        theme.extension<AppMetrics>()!.motion.snackbar,
        const Duration(seconds: 4),
      );
      expect(
        theme.extension<AppMetrics>()!.motion.snackbarRetry,
        const Duration(seconds: 6),
      );
    });

    test('$name theme uses Inter with Hind Siliguri for Bangla', () {
      expect(theme.textTheme.bodyMedium?.fontFamily, 'Inter');
      expect(
        theme.textTheme.bodyMedium?.fontFamilyFallback,
        contains('HindSiliguri'),
      );
    });
  }
}
