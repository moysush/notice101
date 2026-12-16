import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice101/features/notices/domain/entities/localized_text.dart';
import 'package:notice101/features/notices/domain/entities/notice.dart';
import 'package:notice101/features/notices/domain/entities/notice_feed.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

/// JSON shape of GET /notices. Field names are mapped to snake_case
/// in build.yaml (titleEn <-> title_en).
@freezed
abstract class NoticeFeedDto with _$NoticeFeedDto {
  const NoticeFeedDto._();

  const factory NoticeFeedDto({
    required DateTime serverTime,
    required List<NoticeDto> notices,
  }) = _NoticeFeedDto;

  factory NoticeFeedDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeFeedDtoFromJson(json);

  /// Converts to the domain model. A read state saved on this device wins
  /// over the server's, in either direction (marked read or marked unread).
  NoticeFeed toEntity({required Map<String, bool> readOverrides}) {
    final mapped = [
      for (final dto in notices)
        dto.toEntity(readOverride: readOverrides[dto.id]),
    ]..sort((a, b) => b.publishedAt.compareTo(a.publishedAt)); // newest first

    return NoticeFeed(serverTime: serverTime, notices: mapped);
  }
}

@freezed
abstract class NoticeDto with _$NoticeDto {
  const NoticeDto._();

  const factory NoticeDto({
    required String id,
    required String category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    @Default(false) bool isRead,
    String? link,
  }) = _NoticeDto;

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  Notice toEntity({bool? readOverride}) {
    return Notice(
      id: id,
      // Unknown categories fall back to "general" instead of crashing.
      category:
          NoticeCategory.values.asNameMap()[category] ?? NoticeCategory.general,
      title: LocalizedText(en: titleEn, bn: titleBn),
      body: LocalizedText(en: bodyEn, bn: bodyBn),
      publishedAt: publishedAt,
      isRead: readOverride ?? isRead,
      link: link,
    );
  }
}
