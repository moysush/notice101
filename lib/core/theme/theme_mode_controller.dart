import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_mode_controller.g.dart';

const _themeModeKey = 'theme_mode';

/// Missing or unknown saved values fall back to following the system.
ThemeMode themeModeFromStorage(String? value) {
  for (final mode in ThemeMode.values) {
    if (mode.name == value) return mode;
  }
  return ThemeMode.system;
}

/// Read once in `main` before the first frame, so a saved override does
/// not flash the wrong theme on startup.
Future<ThemeMode> loadThemeMode() async {
  final saved = await SharedPreferencesAsync().getString(_themeModeKey);
  return themeModeFromStorage(saved);
}

@Riverpod(keepAlive: true)
ThemeMode initialThemeMode(Ref ref) => ThemeMode.system;

@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() => ref.watch(initialThemeModeProvider);

  Future<void> select(ThemeMode mode) async {
    state = mode;
    try {
      await SharedPreferencesAsync().setString(_themeModeKey, mode.name);
    } catch (_) {
      // The choice still applies for this session if saving fails.
    }
  }
}
