import 'package:notice101/features/notices/domain/repositories/notice_repository.dart';

/// Saves the given notices as read: `await markAllNoticesRead(ids)`.
class MarkAllNoticesRead {
  const MarkAllNoticesRead(this._repository);

  final NoticeRepository _repository;

  Future<void> call(List<String> ids) => _repository.markAllRead(ids);
}
