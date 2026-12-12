import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice101/app/theme/app_theme.dart';
import 'package:notice101/features/notices/presentation/formatters.dart';
import 'package:notice101/features/notices/presentation/notices_view_providers.dart';

/// All · Unread (count) · Exams · Classes · General
class FilterChipsBar extends ConsumerWidget {
  const FilterChipsBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedFilterProvider);
    final unreadCount = ref.watch(unreadCountProvider);
    final spacing = context.spacing;

    return Wrap(
      spacing: spacing.sm,
      runSpacing: spacing.sm,
      children: [
        for (final filter in NoticeFilter.values)
          _FilterChip(
            filter: filter,
            isSelected: filter == selected,
            count: filter == NoticeFilter.unread ? unreadCount : 0,
            onSelected: () {
              ref.read(selectedFilterProvider.notifier).select(filter);
              ref.read(expandedNoticeIdProvider.notifier).collapse();
            },
          ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.filter,
    required this.isSelected,
    required this.count,
    required this.onSelected,
  });

  final NoticeFilter filter;
  final bool isSelected;
  final int count;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return ChoiceChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(context.tr(filter.labelKey)),
          if (count > 0) ...[
            SizedBox(width: context.spacing.xs + 2),
            _CountBadge(count: count, onPrimary: isSelected),
          ],
        ],
      ),
      labelStyle: context.text.labelLarge?.copyWith(
        color: isSelected ? colors.onPrimary : colors.onSurface,
      ),
      selected: isSelected,
      showCheckmark: false,
      selectedColor: colors.primary,
      shape: const StadiumBorder(),
      side: BorderSide(color: isSelected ? colors.primary : colors.outline),
      onSelected: (_) => onSelected(),
    );
  }
}

/// The unread badge. It counts down the moment a notice is opened.
class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count, required this.onPrimary});

  final int count;

  /// True when drawn on a selected (filled) chip, so colours flip.
  final bool onPrimary;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    final locale = context.locale.toString();
    final number = formatCount(count, locale);

    return Semantics(
      label: context.tr('notices.unreadCount', namedArgs: {'n': number}),
      child: ExcludeSemantics(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.sm - 2,
            vertical: spacing.xs / 2,
          ),
          decoration: BoxDecoration(
            color: onPrimary ? colors.onPrimary : colors.primary,
            borderRadius: BorderRadius.circular(spacing.lg),
          ),
          child: Text(
            number,
            style: context.text.labelSmall?.copyWith(
              color: onPrimary ? colors.primary : colors.onPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
