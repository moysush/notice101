import 'package:dio/dio.dart';
import 'package:notice101/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:notice101/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice101/features/notices/domain/repositories/notice_repository.dart';

/// Combines the remote API and local storage, and turns every technical
/// error into a [NoticeFailure].
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._remote, this._local);

  final NoticeRemoteDataSource _remote;
  final NoticeLocalDataSource _local;

  @override
  Future<NoticeFeed> fetchNotices() async {
    try {
      final dto = await _remote.fetchNotices();
      final overrides = await _local.overrides();
      return dto.toEntity(readOverrides: overrides);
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
    await _saveLocally([id], isRead: true);
  }

  @override
  Future<void> markUnread(String id) async {
    try {
      await _remote.markUnread(id);
    } on DioException catch (error) {
      throw NoticeFailure(error);
    }
    await _saveLocally([id], isRead: false);
  }

  @override
  Future<void> markAllRead(List<String> ids) async {
    try {
      await _remote.markAllRead();
    } on DioException catch (error) {
      throw NoticeFailure(error);
    }
    await _saveLocally(ids, isRead: true);
  }

  /// The server already accepted the change, so a local storage problem
  /// must not undo it in the UI. The next load fixes any gap.
  Future<void> _saveLocally(List<String> ids, {required bool isRead}) async {
    try {
      await _local.setRead(ids, isRead: isRead);
    } catch (_) {
      // Ignored on purpose (see above).
    }
  }
}
