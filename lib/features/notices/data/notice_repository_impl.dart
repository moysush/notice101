import 'package:dio/dio.dart';
import 'package:notice101/core/debug/debug_flags.dart';
import 'package:notice101/core/network/internet_checker.dart';
import 'package:notice101/features/notices/data/mock_notice_adapter.dart';
import 'package:notice101/features/notices/data/notice_local_source.dart';
import 'package:notice101/features/notices/data/notice_remote_source.dart';
import 'package:notice101/features/notices/domain/notice.dart';
import 'package:notice101/features/notices/domain/notice_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'notice_repository_impl.g.dart';

/// Combines the remote API and local storage, and turns every technical
/// error into a [NoticeFailure].
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required NoticeRemoteSource remote,
    required NoticeLocalSource local,
  }) : _remote = remote,
       _local = local;

  final NoticeRemoteSource _remote;
  final NoticeLocalSource _local;

  @override
  Future<NoticeFeed> fetchNotices() async {
    try {
      final dto = await _remote.fetchNotices();
      final readIds = await _local.readIds();
      return dto.toEntity(locallyReadIds: readIds);
    } on DioException catch (error) {
      throw NoticeFailure(error);
    }
  }

  @override
  Future<void> markRead(String id) async {
    try {
      await _remote.markRead(id);
    } on DioException catch (error) {
      throw NoticeFailure(error);
    }
    await _saveLocally([id]);
  }

  @override
  Future<void> markAllRead(List<String> ids) async {
    try {
      await _remote.markAllRead();
    } on DioException catch (error) {
      throw NoticeFailure(error);
    }
    await _saveLocally(ids);
  }

  /// The server already accepted the change, so a local storage problem
  /// must not undo it in the UI. The next load fixes any gap.
  Future<void> _saveLocally(List<String> ids) async {
    try {
      await _local.addReadIds(ids);
    } catch (_) {
      // Ignored on purpose (see above).
    }
  }
}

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

@Riverpod(keepAlive: true)
NoticeRepository noticeRepositoryImpl(Ref ref) {
  return NoticeRepositoryImpl(
    remote: NoticeRemoteSource(ref.watch(noticeDioProvider)),
    local: NoticeLocalSource(SharedPreferencesAsync()),
  );
}
