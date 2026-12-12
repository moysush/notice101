import 'package:dio/dio.dart';
import 'package:notice101/core/debug/debug_flags.dart';
import 'package:notice101/core/network/internet_checker.dart';
import 'package:notice101/features/notices/data/datasources/mock/mock_notice_adapter.dart';
import 'package:notice101/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:notice101/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice101/features/notices/domain/repositories/notice_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'notice_data_providers.g.dart';

/// Dio with the mock server plugged in. To use a real API, remove the
/// adapter line and change baseUrl. Nothing else in the app changes.
@Riverpod(keepAlive: true)
Dio noticeDio(Ref ref) {
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.api'))
    ..httpClientAdapter = MockNoticeAdapter(
      flags: ref.watch(debugFlagsProvider),
      internet: const InternetChecker(),
    );
  ref.onDispose(dio.close);
  return dio;
}

/// The real repository. `main.dart` plugs it into the presentation layer's
/// `noticeRepositoryProvider`.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepositoryImpl(Ref ref) {
  return NoticeRepositoryImpl(
    remote: NoticeRemoteDataSource(ref.watch(noticeDioProvider)),
    local: NoticeLocalDataSource(SharedPreferencesAsync()),
  );
}
