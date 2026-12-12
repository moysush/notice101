import 'package:notice101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice101/features/notices/domain/repositories/notice_repository.dart';

/// Loads all notices. Call it like a function: `await getNotices()`.
class GetNotices {
  const GetNotices(this._repository);

  final NoticeRepository _repository;

  Future<NoticeFeed> call() => _repository.fetchNotices();
}
