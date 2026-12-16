import 'package:notice101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice101/features/notices/domain/usecases/get_notices.dart';
import 'package:notice101/features/notices/domain/usecases/mark_all_notices_read.dart';
import 'package:notice101/features/notices/domain/usecases/mark_notice_read.dart';
import 'package:notice101/features/notices/domain/usecases/mark_notice_unread.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_providers.g.dart';

/// The repository the presentation layer works with. It is only an
/// interface here; `main.dart` (the composition root) overrides it with the
/// data layer's implementation, and tests override it with a fake.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError('Override noticeRepositoryProvider in main.dart');
}

@Riverpod(keepAlive: true)
GetNotices getNotices(Ref ref) {
  return GetNotices(ref.watch(noticeRepositoryProvider));
}

@Riverpod(keepAlive: true)
MarkNoticeRead markNoticeRead(Ref ref) {
  return MarkNoticeRead(ref.watch(noticeRepositoryProvider));
}

@Riverpod(keepAlive: true)
MarkNoticeUnread markNoticeUnread(Ref ref) {
  return MarkNoticeUnread(ref.watch(noticeRepositoryProvider));
}

@Riverpod(keepAlive: true)
MarkAllNoticesRead markAllNoticesRead(Ref ref) {
  return MarkAllNoticesRead(ref.watch(noticeRepositoryProvider));
}
