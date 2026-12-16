import 'package:notice101/features/notices/domain/entities/notice_feed.dart';

/// What the app needs from "somewhere that stores notices".
///
/// Plain Dart: no Flutter, no Riverpod, no Dio. The data layer implements
/// it; the presentation layer only ever sees this interface.
abstract interface class NoticeRepository {
  /// Throws `NoticeFailure` if the notices could not be loaded.
  Future<NoticeFeed> fetchNotices();

  /// Throws `NoticeFailure` if the save failed.
  Future<void> markRead(String id);

  /// Throws `NoticeFailure` if the save failed.
  Future<void> markUnread(String id);

  /// Throws `NoticeFailure` if the save failed.
  Future<void> markAllRead(List<String> ids);
}
