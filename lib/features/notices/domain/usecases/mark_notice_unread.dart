import 'package:notice101/features/notices/domain/repositories/notice_repository.dart';

/// Saves one notice as unread: `await markNoticeUnread(id)`.
class MarkNoticeUnread {
  const MarkNoticeUnread(this._repository);

  final NoticeRepository _repository;

  Future<void> call(String id) => _repository.markUnread(id);
}
