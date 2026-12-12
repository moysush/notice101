import 'package:notice101/features/notices/domain/notice.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_repository.g.dart';

/// The only error the UI ever sees. Raw network errors stay in the data
/// layer, so screens can show friendly messages instead.
class NoticeFailure implements Exception {
  const NoticeFailure([this.cause]);

  final Object? cause;

  @override
  String toString() => 'NoticeFailure($cause)';
}

/// What the app needs from "somewhere that stores notices".
/// The presentation layer depends on this, never on the data layer.
abstract interface class NoticeRepository {
  /// Throws [NoticeFailure] if the notices could not be loaded.
  Future<NoticeFeed> fetchNotices();

  /// Throws [NoticeFailure] if the save failed.
  Future<void> markRead(String id);

  /// Throws [NoticeFailure] if the save failed.
  Future<void> markAllRead(List<String> ids);
}

/// Overridden in main.dart with the real implementation (and in tests
/// with a fake one).
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError('Override noticeRepositoryProvider in main.dart');
}
