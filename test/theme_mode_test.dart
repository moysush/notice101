import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice101/core/theme/theme_mode_controller.dart';

void main() {
  test('unknown or missing stored theme falls back to system', () {
    expect(themeModeFromStorage(null), ThemeMode.system);
    expect(themeModeFromStorage('sepia'), ThemeMode.system);
    expect(themeModeFromStorage('dark'), ThemeMode.dark);
    expect(themeModeFromStorage('light'), ThemeMode.light);
  });

  test(
    'controller starts from the preloaded mode and changes at once',
    () async {
      final container = ProviderContainer(
        overrides: [initialThemeModeProvider.overrideWithValue(ThemeMode.dark)],
      );
      addTearDown(container.dispose);

      expect(container.read(themeModeControllerProvider), ThemeMode.dark);

      await container
          .read(themeModeControllerProvider.notifier)
          .select(ThemeMode.light);
      expect(container.read(themeModeControllerProvider), ThemeMode.light);
    },
  );
}
