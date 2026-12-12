import 'package:notice101/features/notices/domain/repositories/notice_repository.dart';

/// Saves one notice as read: `await markNoticeRead(id)`.
class MarkNoticeRead {
  const MarkNoticeRead(this._repository);

  final NoticeRepository _repository;

  Future<void> call(String id) => _repository.markRead(id);
}
