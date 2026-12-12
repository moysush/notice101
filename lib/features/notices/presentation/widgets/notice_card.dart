import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:notice101/app/theme/app_theme.dart';
import 'package:notice101/features/notices/domain/notice.dart';
import 'package:notice101/features/notices/presentation/formatters.dart';

/// One notice. Tapping it opens it in place to show the full text.
///
/// Unread is shown in three ways, not just colour: a "New" label, a bold
/// title and full opacity. Read notices fade back.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    required this.notice,
    required this.now,
    required this.isExpanded,
    required this.onTap,
    super.key,
  });

  final Notice notice;
  final DateTime now;
  final bool isExpanded;
  final VoidCallback onTap;

  static const _animation = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;
    final spacing = context.spacing;
    final language = context.locale.languageCode;
    final isUnread = !notice.isRead;

    final time = formatNoticeTime(
      published: notice.publishedAt,
      now: now,
      locale: context.locale.toString(),
      tr: context.tr,
    );
    final category = context.tr('category.${notice.category.name}');

    return Semantics(
      container: true,
      expanded: isExpanded,
      label: context.tr(isUnread ? 'notices.unreadA11y' : 'notices.readA11y'),
      child: AnimatedOpacity(
        // The open card stays clear while it is being read.
        opacity: isUnread || isExpanded ? 1 : 0.6,
        duration: _animation,
        child: Material(
          color: colors.surface,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(spacing.radius),
            side: BorderSide(
              color: isUnread ? colors.outline : colors.outlineVariant,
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
                              style: text.titleSmall?.copyWith(
                                fontWeight: isUnread
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: spacing.xs / 2),
                            Text(
                              '$time · $category',
                              style: text.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isUnread) ...[
                        SizedBox(width: spacing.sm),
                        const _NewLabel(),
                      ],
                    ],
                  ),
                  AnimatedSize(
                    duration: _animation,
                    curve: Curves.easeOut,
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
    final icon = switch (category) {
      NoticeCategory.exams => Icons.campaign_outlined,
      NoticeCategory.classes => Icons.videocam_outlined,
      NoticeCategory.general => Icons.description_outlined,
    };

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: isUnread
            ? colors.primaryContainer
            : colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(context.spacing.sm),
      ),
      child: Icon(
        icon,
        size: 22,
        color: isUnread ? colors.onPrimaryContainer : colors.onSurfaceVariant,
      ),
    );
  }
}

class _NewLabel extends StatelessWidget {
  const _NewLabel();

  @override
  Widget build(BuildContext context) {
    return Text(
      context.tr('notices.new'),
      style: context.text.labelMedium?.copyWith(
        color: context.colors.primary,
        fontWeight: FontWeight.w700,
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
          Divider(height: 1, color: context.colors.outlineVariant),
          SizedBox(height: spacing.md),
          Text(notice.body.of(language), style: context.text.bodyMedium),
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
    await Clipboard.setData(ClipboardData(text: link));
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: link,
      child: ActionChip(
        avatar: Icon(Icons.link, size: 18, color: context.colors.primary),
        label: Text(context.tr('notices.attachment')),
        onPressed: () => _copy(context),
      ),
    );
  }
}
