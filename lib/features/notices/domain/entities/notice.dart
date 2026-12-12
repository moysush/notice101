import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice101/features/notices/domain/entities/localized_text.dart';

part 'notice.freezed.dart';

enum NoticeCategory { classes, exams, general }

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
