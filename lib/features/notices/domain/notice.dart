import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

enum NoticeCategory { classes, exams, general }

/// A text that exists in English and Bangla.
@freezed
abstract class LocalizedText with _$LocalizedText {
  const LocalizedText._();

  const factory LocalizedText({required String en, required String bn}) =
      _LocalizedText;

  /// Picks the text for a language code ('en' or 'bn'). Defaults to English.
  String of(String languageCode) => languageCode == 'bn' ? bn : en;
}

@freezed
abstract class Notice with _$Notice {
  const factory Notice({
    required String id,
    required NoticeCategory category,
    required LocalizedText title,
    required LocalizedText body,
    required DateTime publishedAt,
    required bool isRead,
    String? link,
  }) = _Notice;
}

/// What one load returns: the notices plus the server's clock, so
/// "2 h ago" is counted from the server time, not the phone's clock.
@freezed
abstract class NoticeFeed with _$NoticeFeed {
  const factory NoticeFeed({
    required DateTime serverTime,
    required List<Notice> notices,
  }) = _NoticeFeed;
}
