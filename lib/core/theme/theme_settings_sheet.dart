import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice101/core/design_system/design_system.dart';
import 'package:notice101/core/theme/theme_mode_controller.dart';

/// System / Light / Dark. Applies as soon as an option is picked.
class ThemeSettingsSheet extends ConsumerWidget {
  const ThemeSettingsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeControllerProvider);
    final spacing = context.spacing;

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: spacing.lg),
            child: Text(
              context.tr('theme.title'),
              style: context.textStyles.sectionTitle,
            ),
          ),
          SizedBox(height: spacing.sm),
          RadioGroup<ThemeMode>(
            groupValue: mode,
            onChanged: (value) {
              if (value != null) {
                unawaited(
                  ref.read(themeModeControllerProvider.notifier).select(value),
                );
              }
            },
            child: Column(
              children: [
                for (final option in ThemeMode.values)
                  RadioListTile<ThemeMode>(
                    value: option,
                    title: Text(context.tr('theme.${option.name}')),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: spacing.lg,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
