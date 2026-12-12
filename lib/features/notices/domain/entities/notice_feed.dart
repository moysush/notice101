import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice101/features/notices/domain/entities/notice.dart';

part 'notice_feed.freezed.dart';

/// What one load returns: the notices plus the server's clock, so
/// "2 h ago" is counted from the server time, not the phone's clock.
@freezed
abstract class NoticeFeed with _$NoticeFeed {
  const factory NoticeFeed({
    required DateTime serverTime,
    required List<Notice> notices,
  }) = _NoticeFeed;
}
