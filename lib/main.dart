import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:notice101/app/app.dart';
import 'package:notice101/core/theme/theme_mode_controller.dart';
import 'package:notice101/features/notices/data/notice_data_providers.dart';
import 'package:notice101/features/notices/presentation/providers/notice_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  // Loads weekday/month names for both languages ("Mon", "সোম").
  await initializeDateFormatting();
  final initialThemeMode = await loadThemeMode();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: ProviderScope(
        // Riverpod 3 retries failed providers by default. We turn that off,
        // so a failed load shows the error state and the user decides to retry.
        retry: (retryCount, error) => null,
        overrides: [
          // Composition root: the only place where the data layer is
          // connected. Presentation only knows the NoticeRepository interface.
          noticeRepositoryProvider.overrideWith(
            (ref) => ref.watch(noticeRepositoryImplProvider),
          ),
          initialThemeModeProvider.overrideWithValue(initialThemeMode),
        ],
        child: const NoticeApp(),
      ),
    ),
  );
}
