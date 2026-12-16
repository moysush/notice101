import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice101/core/design_system/design_system.dart';
import 'package:notice101/core/theme/theme_settings_sheet.dart';
import 'package:notice101/features/notices/domain/entities/notice.dart';
import 'package:notice101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice101/features/notices/presentation/controllers/notices_controller.dart';
import 'package:notice101/features/notices/presentation/controllers/notices_view_providers.dart';
import 'package:notice101/features/notices/presentation/widgets/debug_sheet.dart';
import 'package:notice101/features/notices/presentation/widgets/filter_chips_bar.dart';
import 'package:notice101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice101/features/notices/presentation/widgets/notices_skeleton.dart';
import 'package:notice101/features/notices/presentation/widgets/state_message_view.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(noticesControllerProvider);
    final hardLoading =
        notices.isLoading &&
        ref.read(noticesControllerProvider.notifier).hardReloading;
    final feed = hardLoading ? null : notices.value;
    final hasNotices = feed?.notices.isNotEmpty ?? false;

    final Widget body;
    if (feed != null) {
      // Data wins: keep showing the list while a refresh runs, and also
      // after a failed refresh (a snackbar explains it).
      body = RefreshIndicator(
        onRefresh: () => _refresh(context, ref),
        child: _NoticeList(feed: feed),
      );
    } else if (notices.isLoading) {
      body = NoticesSkeleton(semanticLabel: context.tr('notices.loading'));
    } else {
      body = RefreshIndicator(
        onRefresh: () => _refresh(context, ref),
        child: _FillScrollable(
          child: StateMessageView(
            icon: Icons.warning_amber_rounded,
            isError: true,
            title: context.tr('error.loadTitle'),
            message: context.tr('error.loadBody'),
            action: FilledButton(
              onPressed: () => ref.invalidate(noticesControllerProvider),
              child: Text(context.tr('common.retry')),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('notices.title')),
        actions: [
          if (hasNotices) const _MarkAllReadButton(),
          const _LanguageButton(),
          const _SettingsButton(),
          if (kDebugMode) const _DebugButton(),
        ],
      ),
      body: SafeArea(top: false, child: body),
    );
  }
}

class _NoticeList extends ConsumerWidget {
  const _NoticeList({required this.feed});

  final NoticeFeed feed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final visible = ref.watch(visibleNoticesProvider);
    final filter = ref.watch(selectedFilterProvider);
    final expandedId = ref.watch(expandedNoticeIdProvider);

    return CustomScrollView(
      // Lets pull-to-refresh work even when the list is short or empty.
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        if (feed.notices.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: StateMessageView(
              icon: Icons.campaign_outlined,
              title: context.tr('empty.noNoticesTitle'),
              message: context.tr('empty.noNoticesBody'),
            ),
          )
        else ...[
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              spacing.lg,
              spacing.sm,
              spacing.lg,
              spacing.md,
            ),
            sliver: const SliverToBoxAdapter(child: FilterChipsBar()),
          ),
          if (visible.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: filter == NoticeFilter.unread
                  ? StateMessageView(
                      icon: Icons.task_alt,
                      title: context.tr('empty.caughtUpTitle'),
                      message: context.tr('empty.caughtUpBody'),
                    )
                  : StateMessageView(
                      icon: Icons.inbox_outlined,
                      title: context.tr('empty.categoryTitle'),
                      message: context.tr('empty.categoryBody'),
                    ),
            )
          else
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                spacing.lg,
                0,
                spacing.lg,
                spacing.xl,
              ),
              sliver: SliverList.separated(
                itemCount: visible.length,
                separatorBuilder: (_, _) => SizedBox(height: spacing.sm),
                itemBuilder: (context, index) {
                  final notice = visible[index];
                  return NoticeCard(
                    key: ValueKey(notice.id),
                    notice: notice,
                    now: feed.serverTime,
                    isExpanded: notice.id == expandedId,
                    onTap: () => _onNoticeTap(context, ref, notice),
                    onSwipe: () => _onNoticeSwipe(context, ref, notice),
                  );
                },
              ),
            ),
        ],
      ],
    );
  }
}

class _MarkAllReadButton extends ConsumerWidget {
  const _MarkAllReadButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Drops to 0 at once when tapped, which disables the button and so
    // also blocks a double tap.
    final unreadCount = ref.watch(unreadCountProvider);

    return TextButton(
      onPressed: unreadCount == 0
          ? null
          : () => unawaited(
              _markAllRead(
                messenger: ScaffoldMessenger.of(context),
                controller: ref.read(noticesControllerProvider.notifier),
                message: context.tr('error.markAllFailed'),
                retryLabel: context.tr('common.retry'),
                retryDuration: context.motion.snackbarRetry,
              ),
            ),
      child: Text(context.tr('notices.markAllRead')),
    );
  }
}

class _LanguageButton extends StatelessWidget {
  const _LanguageButton();

  @override
  Widget build(BuildContext context) {
    final isBangla = context.locale.languageCode == 'bn';
    return Tooltip(
      message: context.tr('language.tooltip'),
      child: TextButton(
        onPressed: () => context.setLocale(
          isBangla ? const Locale('en') : const Locale('bn'),
        ),
        child: Text(context.tr('language.switchTo')),
      ),
    );
  }
}

class _SettingsButton extends StatelessWidget {
  const _SettingsButton();

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.settings_outlined),
      tooltip: context.tr('theme.tooltip'),
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (_) => const ThemeSettingsSheet(),
      ),
    );
  }
}

class _DebugButton extends StatelessWidget {
  const _DebugButton();

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.bug_report_outlined),
      tooltip: context.tr('debug.title'),
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (_) => const DebugSheet(),
      ),
    );
  }
}

/// Puts a non-scrolling child into a scroll view, so pull-to-refresh
/// also works on the error screen.
class _FillScrollable extends StatelessWidget {
  const _FillScrollable({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [SliverFillRemaining(hasScrollBody: false, child: child)],
    );
  }
}

// ---------------------------------------------------------------------------
// Actions. Everything taken from `context` is read before the first `await`,
// because the widget may be gone when the save finishes.
// ---------------------------------------------------------------------------

Future<void> _refresh(BuildContext context, WidgetRef ref) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = context.tr('error.refreshFailed');
  final duration = context.motion.snackbar;
  try {
    ref.invalidate(noticesControllerProvider);
    await ref.read(noticesControllerProvider.future);
  } catch (_) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), duration: duration));
  }
}

/// Opens or closes a card. Opening an unread card marks it read at once.
void _onNoticeTap(BuildContext context, WidgetRef ref, Notice notice) {
  final isOpening = ref.read(expandedNoticeIdProvider) != notice.id;
  ref.read(expandedNoticeIdProvider.notifier).toggle(notice.id);
  if (!isOpening || notice.isRead) return;

  unawaited(
    _markRead(
      messenger: ScaffoldMessenger.of(context),
      controller: ref.read(noticesControllerProvider.notifier),
      id: notice.id,
      message: context.tr('error.markReadFailed'),
      retryLabel: context.tr('common.retry'),
      retryDuration: context.motion.snackbarRetry,
    ),
  );
}

Future<void> _markRead({
  required ScaffoldMessengerState messenger,
  required NoticesController controller,
  required String id,
  required String message,
  required String retryLabel,
  required Duration retryDuration,
}) async {
  final saved = await controller.markRead(id);
  if (saved) return;
  _showRetrySnackBar(
    messenger: messenger,
    message: message,
    retryLabel: retryLabel,
    duration: retryDuration,
    onRetry: () => _markRead(
      messenger: messenger,
      controller: controller,
      id: id,
      message: message,
      retryLabel: retryLabel,
      retryDuration: retryDuration,
    ),
  );
}

/// Swipe: unread -> read or read -> unread, with Undo or Retry.
Future<void> _onNoticeSwipe(
  BuildContext context,
  WidgetRef ref,
  Notice notice,
) {
  return _saveFromSwipe(
    messenger: ScaffoldMessenger.of(context),
    controller: ref.read(noticesControllerProvider.notifier),
    id: notice.id,
    isRead: !notice.isRead,
    undoLabel: context.tr('common.undo'),
    retryLabel: context.tr('common.retry'),
    doneIfRead: context.tr('notices.markedRead'),
    doneIfUnread: context.tr('notices.markedUnread'),
    failedIfRead: context.tr('error.markReadFailed'),
    failedIfUnread: context.tr('error.markUnreadFailed'),
    successDuration: context.motion.snackbar,
    retryDuration: context.motion.snackbarRetry,
  );
}

/// Shared by swipe and Undo: save one notice's read state, then offer Undo
/// on success or Retry on failure. The opposite action is just another call.
Future<void> _saveFromSwipe({
  required ScaffoldMessengerState messenger,
  required NoticesController controller,
  required String id,
  required bool isRead,
  required String undoLabel,
  required String retryLabel,
  required String doneIfRead,
  required String doneIfUnread,
  required String failedIfRead,
  required String failedIfUnread,
  required Duration successDuration,
  required Duration retryDuration,
}) async {
  final saved = isRead
      ? await controller.markRead(id)
      : await controller.markUnread(id);
  if (!saved) {
    _showRetrySnackBar(
      messenger: messenger,
      message: isRead ? failedIfRead : failedIfUnread,
      retryLabel: retryLabel,
      duration: retryDuration,
      onRetry: () => _saveFromSwipe(
        messenger: messenger,
        controller: controller,
        id: id,
        isRead: isRead,
        undoLabel: undoLabel,
        retryLabel: retryLabel,
        doneIfRead: doneIfRead,
        doneIfUnread: doneIfUnread,
        failedIfRead: failedIfRead,
        failedIfUnread: failedIfUnread,
        successDuration: successDuration,
        retryDuration: retryDuration,
      ),
    );
    return;
  }
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(isRead ? doneIfRead : doneIfUnread),
        duration: successDuration,
        persist: false,
        action: SnackBarAction(
          label: undoLabel,
          onPressed: () => unawaited(
            _saveFromSwipe(
              messenger: messenger,
              controller: controller,
              id: id,
              isRead: !isRead,
              undoLabel: undoLabel,
              retryLabel: retryLabel,
              doneIfRead: doneIfRead,
              doneIfUnread: doneIfUnread,
              failedIfRead: failedIfRead,
              failedIfUnread: failedIfUnread,
              successDuration: successDuration,
              retryDuration: retryDuration,
            ),
          ),
        ),
      ),
    );
}

Future<void> _markAllRead({
  required ScaffoldMessengerState messenger,
  required NoticesController controller,
  required String message,
  required String retryLabel,
  required Duration retryDuration,
}) async {
  final saved = await controller.markAllRead();
  if (saved) return;
  _showRetrySnackBar(
    messenger: messenger,
    message: message,
    retryLabel: retryLabel,
    duration: retryDuration,
    onRetry: () => _markAllRead(
      messenger: messenger,
      controller: controller,
      message: message,
      retryLabel: retryLabel,
      retryDuration: retryDuration,
    ),
  );
}

/// The kind rollback message: no raw error, just what happened and Retry.
void _showRetrySnackBar({
  required ScaffoldMessengerState messenger,
  required String message,
  required String retryLabel,
  required Duration duration,
  required VoidCallback onRetry,
}) {
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        persist: false,
        action: SnackBarAction(label: retryLabel, onPressed: onRetry),
      ),
    );
}
