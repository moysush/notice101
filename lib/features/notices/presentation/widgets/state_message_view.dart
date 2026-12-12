import 'package:flutter/material.dart';
import 'package:notice101/app/theme/app_theme.dart';

/// A centred icon, title and message, with an optional button.
/// Used for the empty, "all caught up" and error states.
class StateMessageView extends StatelessWidget {
  const StateMessageView({
    required this.icon,
    required this.title,
    required this.message,
    this.isError = false,
    this.action,
    super.key,
  });

  final IconData icon;
  final String title;
  final String message;
  final bool isError;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;
    final spacing = context.spacing;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(spacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: isError
                    ? colors.errorContainer
                    : colors.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 32,
                color: isError
                    ? colors.onErrorContainer
                    : colors.onPrimaryContainer,
              ),
            ),
            SizedBox(height: spacing.lg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            SizedBox(height: spacing.xs),
            Text(
              message,
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
            if (action case final action?) ...[
              SizedBox(height: spacing.lg),
              action,
            ],
          ],
        ),
      ),
    );
  }
}
