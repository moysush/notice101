import 'package:flutter/material.dart';
import 'package:notice101/core/design_system/design_system.dart';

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
    final textStyles = context.textStyles;
    final spacing = context.spacing;
    final sizes = context.sizes;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(spacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: sizes.stateIllustration,
              height: sizes.stateIllustration,
              decoration: BoxDecoration(
                color: isError ? colors.dangerSubtle : colors.brandSubtle,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: sizes.iconLg,
                color: isError ? colors.onDangerSubtle : colors.onBrandSubtle,
              ),
            ),
            SizedBox(height: spacing.lg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: textStyles.stateTitle,
            ),
            SizedBox(height: spacing.xs),
            Text(
              message,
              textAlign: TextAlign.center,
              style: textStyles.stateMessage,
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
