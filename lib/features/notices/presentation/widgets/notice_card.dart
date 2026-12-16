import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:notice101/core/design_system/design_system.dart';
import 'package:notice101/features/notices/domain/entities/notice.dart';
import 'package:notice101/features/notices/presentation/utils/notice_formatters.dart';

/// One notice. Tapping it opens it in place to show the full text.
///
/// Unread is shown in four ways, not just colour: a "New" label, a bold
/// title, a stronger border and full opacity. Read notices fade back.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    required this.notice,
    required this.now,
    required this.isExpanded,
    required this.onTap,
    required this.onSwipe,
    super.key,
  });

  final Notice notice;
  final DateTime now;
  final bool isExpanded;
  final VoidCallback onTap;

  /// Swipe right on an unread card marks it read; swipe left on a read
  /// card marks it unread. Resolves when the save (and its snackbar) is done.
  final Future<void> Function() onSwipe;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final spacing = context.spacing;
    final motion = context.motion;
    final language = context.locale.languageCode;
    final isUnread = !notice.isRead;

    final time = formatNoticeTime(
      published: notice.publishedAt,
      now: now,
      locale: context.locale.toString(),
      tr: context.tr,
    );
    final category = context.tr('category.${notice.category.name}');

    return Dismissible(
      key: ValueKey('swipe-${notice.id}'),
      direction: isUnread
          ? DismissDirection.startToEnd
          : DismissDirection.endToStart,
      background: _SwipeBackground(
        icon: Icons.done_all,
        label: context.tr('notices.swipeRead'),
        background: colors.brandSubtle,
        foreground: colors.onBrandSubtle,
        alignment: Alignment.centerLeft,
      ),
      secondaryBackground: _SwipeBackground(
        icon: Icons.mark_email_unread_outlined,
        label: context.tr('notices.swipeUnread'),
        background: colors.mutedSubtle,
        foreground: colors.onMutedSubtle,
        alignment: Alignment.centerRight,
      ),
      // Always snap back: the card stays, only its read state changes.
      confirmDismiss: (_) async {
        await onSwipe();
        return false;
      },
      child: Semantics(
        container: true,
        expanded: isExpanded,
        label: context.tr(isUnread ? 'notices.unreadA11y' : 'notices.readA11y'),
        child: AnimatedOpacity(
          // The open card stays clear while it is being read.
          opacity: isUnread || isExpanded
              ? context.opacity.full
              : context.opacity.readItem,
          duration: motion.fast,
          child: Material(
            color: colors.surface,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(context.radius.md),
              side: BorderSide(
                color: isUnread ? colors.borderStrong : colors.borderSubtle,
                width: context.sizes.hairline,
              ),
            ),
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: EdgeInsets.all(spacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _CategoryIcon(
                          category: notice.category,
                          isUnread: isUnread,
                        ),
                        SizedBox(width: spacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                notice.title.of(language),
                                style: isUnread
                                    ? textStyles.cardTitleUnread
                                    : textStyles.cardTitleRead,
                              ),
                              SizedBox(height: spacing.xs),
                              Text(
                                '$time · $category',
                                style: textStyles.cardMeta,
                              ),
                            ],
                          ),
                        ),
                        if (isUnread) ...[
                          SizedBox(width: spacing.sm),
                          Text(
                            context.tr('notices.new'),
                            style: textStyles.statusLabel,
                          ),
                        ],
                      ],
                    ),
                    AnimatedSize(
                      duration: motion.fast,
                      curve: motion.curve,
                      alignment: Alignment.topCenter,
                      child: isExpanded
                          ? _ExpandedBody(notice: notice, language: language)
                          : const SizedBox(width: double.infinity),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
    required this.alignment,
  });

  final IconData icon;
  final String label;
  final Color background;
  final Color foreground;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(context.radius.md),
      ),
      child: Align(
        alignment: alignment,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing.lg),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: context.sizes.iconMd, color: foreground),
              SizedBox(width: spacing.sm),
              Text(
                label,
                style: context.textStyles.chipLabel.copyWith(color: foreground),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryIcon extends StatelessWidget {
  const _CategoryIcon({required this.category, required this.isUnread});

  final NoticeCategory category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final sizes = context.sizes;
    final icon = switch (category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.description_rounded,
    };

    return Container(
      width: sizes.iconTile,
      height: sizes.iconTile,
      decoration: BoxDecoration(
        color: isUnread ? colors.brandSubtle : colors.mutedSubtle,
        borderRadius: BorderRadius.circular(context.radius.sm),
      ),
      child: Icon(
        icon,
        size: sizes.iconMd,
        color: isUnread ? colors.onBrandSubtle : colors.onMutedSubtle,
      ),
    );
  }
}

class _ExpandedBody extends StatelessWidget {
  const _ExpandedBody({required this.notice, required this.language});

  final Notice notice;
  final String language;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return Padding(
      padding: EdgeInsets.only(top: spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(
            height: context.sizes.hairline,
            thickness: context.sizes.hairline,
            color: context.colors.borderSubtle,
          ),
          SizedBox(height: spacing.md),
          Text(notice.body.of(language), style: context.textStyles.cardBody),
          if (notice.link case final link?) ...[
            SizedBox(height: spacing.md),
            _AttachmentChip(link: link),
          ],
        ],
      ),
    );
  }
}

/// Bonus: shown when a notice has a link. Tapping copies the link.
class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.link});

  final String link;

  Future<void> _copy(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = context.tr('notices.linkCopied');
    final duration = context.motion.snackbar;
    await Clipboard.setData(ClipboardData(text: link));
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), duration: duration));
  }

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: link,
      child: ActionChip(
        avatar: Icon(
          Icons.link,
          size: context.sizes.iconSm,
          color: context.colors.brand,
        ),
        label: Text(context.tr('notices.attachment')),
        onPressed: () => _copy(context),
      ),
    );
  }
}
