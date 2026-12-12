import 'package:notice101/features/notices/domain/entities/notice.dart';
import 'package:notice101/features/notices/presentation/controllers/notices_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_view_providers.g.dart';

/// The filter chips, in the order they are shown.
enum NoticeFilter {
  all('filters.all'),
  unread('filters.unread'),
  exams('filters.exams', NoticeCategory.exams),
  classes('filters.classes', NoticeCategory.classes),
  general('filters.general', NoticeCategory.general);

  const NoticeFilter(this.labelKey, [this.category]);

  /// Translation key for the chip label.
  final String labelKey;

  /// Set for category chips, null for All / Unread.
  final NoticeCategory? category;
}

@riverpod
class SelectedFilter extends _$SelectedFilter {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void select(NoticeFilter filter) => state = filter;
}

/// The card that is open right now (only one at a time), or null.
@riverpod
class ExpandedNoticeId extends _$ExpandedNoticeId {
  @override
  String? build() => null;

  void toggle(String id) => state = state == id ? null : id;

  void collapse() => state = null;
}

/// Worked out from the list, so it updates the moment a notice changes.
@riverpod
int unreadCount(Ref ref) {
  final notices = ref.watch(noticesControllerProvider).value?.notices;
  return notices?.where((n) => !n.isRead).length ?? 0;
}

@riverpod
List<Notice> visibleNotices(Ref ref) {
  final notices =
      ref.watch(noticesControllerProvider).value?.notices ?? const <Notice>[];
  final filter = ref.watch(selectedFilterProvider);
  final openId = ref.watch(expandedNoticeIdProvider);

  return switch (filter) {
    NoticeFilter.all => notices,
    // Keep the open card visible: it just became read, but the student
    // is still reading it. It leaves the list when it is closed.
    NoticeFilter.unread => [
      for (final n in notices)
        if (!n.isRead || n.id == openId) n,
    ],
    _ => [
      for (final n in notices)
        if (n.category == filter.category) n,
    ],
  };
}
