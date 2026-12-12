import 'package:dio/dio.dart';
import 'package:notice101/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:notice101/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice101/features/notices/domain/repositories/notice_repository.dart';

/// Combines the remote API and local storage, and turns every technical
/// error into a [NoticeFailure].
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required NoticeRemoteDataSource remote,
    required NoticeLocalDataSource local,
  }) : _remote = remote,
       _local = local;

  final NoticeRemoteDataSource _remote;
  final NoticeLocalDataSource _local;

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
