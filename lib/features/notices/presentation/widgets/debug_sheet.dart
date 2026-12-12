import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice101/app/theme/app_theme.dart';
import 'package:notice101/core/debug/debug_flags.dart';
import 'package:notice101/features/notices/presentation/notices_controller.dart';

/// Debug-only sheet (opened from the bug icon) to show the error, empty
/// and rollback states without editing code.
class DebugSheet extends ConsumerWidget {
  const DebugSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flags = ref.watch(debugFlagsProvider);
    final spacing = context.spacing;

    return SafeArea(
      child: ListenableBuilder(
        listenable: flags,
        builder: (context, _) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.lg),
              child: Text(
                context.tr('debug.title'),
                style: context.text.titleMedium,
              ),
            ),
            SwitchListTile(
              title: Text(context.tr('debug.failNextLoad')),
              value: flags.failNextLoad,
              onChanged: (value) => flags.failNextLoad = value,
            ),
            SwitchListTile(
              title: Text(context.tr('debug.failNextSave')),
              value: flags.failNextSave,
              onChanged: (value) => flags.failNextSave = value,
            ),
            SwitchListTile(
              title: Text(context.tr('debug.forceEmpty')),
              value: flags.forceEmpty,
              onChanged: (value) => flags.forceEmpty = value,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.lg),
              child: Text(
                context.tr('debug.hint'),
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(spacing.lg),
              child: FilledButton(
                onPressed: () {
                  ref
                      .read(noticesControllerProvider.notifier)
                      .reloadFromScratch();
                  Navigator.of(context).pop();
                },
                child: Text(context.tr('debug.reload')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
