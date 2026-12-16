import 'package:notice101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice101/features/notices/presentation/providers/notice_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_controller.g.dart';

/// Holds the notice list and handles every change to read state.
///
/// Saves are optimistic: the list changes first, then the use case runs.
/// If the save fails, only the notices this call changed are rolled back.
@riverpod
class NoticesController extends _$NoticesController {
  /// Notices whose "read" save is still running (double-tap guard).
  final Set<String> _savingIds = {};
  bool _savingAll = false;

  /// True until a debug "Reload now" finishes. Riverpod keeps the previous
  /// value on every loading state, so the screen needs this to show the
  /// skeleton instead of the old list.
  bool hardReloading = false;

  @override
  Future<NoticeFeed> build() {
    final getNotices = ref.watch(getNoticesProvider);
    return getNotices();
  }

  /// Marks one notice as read. Returns false only when the save failed
  /// (the notice is unread again and the UI should offer Retry).
  Future<bool> markRead(String id) => _saveRead(id, isRead: true);

  /// Marks one notice as unread (swipe or undo). Returns false only when
  /// the save failed (the notice is read again and the UI should offer Retry).
  Future<bool> markUnread(String id) => _saveRead(id, isRead: false);

  Future<bool> _saveRead(String id, {required bool isRead}) async {
    final feed = state.value;
    if (feed == null || _savingAll || _savingIds.contains(id)) return true;
    final notice = feed.notices.where((n) => n.id == id).firstOrNull;
    if (notice == null || notice.isRead == isRead) return true;

    _savingIds.add(id);
    _setRead({id}, isRead: isRead); // 1. optimistic: badge moves at once
    try {
      // 2. save
      if (isRead) {
        await ref.read(markNoticeReadProvider)(id);
      } else {
        await ref.read(markNoticeUnreadProvider)(id);
      }
      // Applied again in case a pull-to-refresh finished during the save.
      _setRead({id}, isRead: isRead);
      return true;
    } catch (_) {
      _setRead({id}, isRead: !isRead); // 3. rollback
      return false;
    } finally {
      _savingIds.remove(id);
    }
  }

  /// Marks every unread notice as read. Returns false only when the save
  /// failed (those notices are unread again).
  Future<bool> markAllRead() async {
    final feed = state.value;
    if (feed == null || _savingAll) return true;
    final unreadIds = {
      for (final n in feed.notices)
        if (!n.isRead) n.id,
    };
    if (unreadIds.isEmpty) return true;

    final markAllNoticesRead = ref.read(markAllNoticesReadProvider);
    _savingAll = true;
    _setRead(unreadIds, isRead: true);
    try {
      await markAllNoticesRead(unreadIds.toList());
      _setRead(unreadIds, isRead: true);
      return true;
    } catch (_) {
      // Only roll back what this call changed, not notices read by hand.
      _setRead(unreadIds, isRead: false);
      return false;
    } finally {
      _savingAll = false;
    }
  }

  /// Debug helper: forget the current list and load again, so the
  /// skeleton -> data / empty / error flow can be shown on demand.
  Future<void> reloadFromScratch() async {
    // Invalidating keeps the previous value, and the screen prefers data over
    // the loading state, so load by hand and let `hardReloading` hide the list.
    hardReloading = true;
    state = const AsyncLoading();
    final getNotices = ref.read(getNoticesProvider);
    final result = await AsyncValue.guard(getNotices.call);
    if (!ref.mounted) return;
    hardReloading = false;
    state = result;
  }

  void _setRead(Set<String> ids, {required bool isRead}) {
    if (!ref.mounted) return;
    final feed = state.value;
    if (feed == null) return;
    state = AsyncData(
      feed.copyWith(
        notices: [
          for (final n in feed.notices)
            ids.contains(n.id) ? n.copyWith(isRead: isRead) : n,
        ],
      ),
    );
  }
}
