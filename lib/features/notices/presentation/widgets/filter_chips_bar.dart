import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice101/core/design_system/design_system.dart';
import 'package:notice101/features/notices/presentation/controllers/notices_view_providers.dart';
import 'package:notice101/features/notices/presentation/utils/notice_formatters.dart';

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
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(context.tr(filter.labelKey)),
          if (count > 0) ...[
            SizedBox(width: context.spacing.xs),
            _CountBadge(count: count, onBrand: isSelected),
          ],
        ],
      ),
      labelStyle: context.textStyles.chipLabel.copyWith(
        color: isSelected ? colors.onBrand : colors.textPrimary,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: context.spacing.md,
        vertical: context.spacing.sm,
      ),
      labelPadding: EdgeInsets.zero,
      selected: isSelected,
      showCheckmark: false,
      selectedColor: colors.brand,
      backgroundColor: colors.surface,
      shape: const StadiumBorder(),
      side: BorderSide(
        color: isSelected ? colors.brand : colors.borderStrong,
        width: context.sizes.hairline,
      ),
      onSelected: (_) => onSelected(),
    );
  }
}

/// The unread badge. It counts down the moment a notice is opened.
class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count, required this.onBrand});

  final int count;

  /// True when drawn on a selected (brand-filled) chip, so colours flip.
  final bool onBrand;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    final number = formatCount(count, context.locale.toString());

    return Semantics(
      label: context.tr('notices.unreadCount', namedArgs: {'n': number}),
      child: ExcludeSemantics(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.sm,
            vertical: spacing.xxs,
          ),
          decoration: BoxDecoration(
            color: onBrand ? colors.onBrand : colors.brand,
            borderRadius: BorderRadius.circular(context.radius.pill),
          ),
          child: Text(
            number,
            style: context.textStyles.badge.copyWith(
              color: onBrand ? colors.brand : colors.onBrand,
            ),
          ),
        ),
      ),
    );
  }
}
