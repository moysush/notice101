import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:notice101/app/app.dart';
import 'package:notice101/features/notices/data/notice_repository_impl.dart';
import 'package:notice101/features/notices/domain/notice_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  // Loads weekday/month names for both languages ("Mon", "সোম").
  await initializeDateFormatting();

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
          // The only place where the data layer is connected to the domain.
          // Screens only know the abstract NoticeRepository.
          noticeRepositoryProvider.overrideWith(
            (ref) => ref.watch(noticeRepositoryImplProvider),
          ),
        ],
        child: const NoticeApp(),
      ),
    ),
  );
}
