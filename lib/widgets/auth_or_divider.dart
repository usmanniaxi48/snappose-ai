import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';

/// Horizontal "OR" divider used between primary and social auth actions.
class AuthOrDivider extends StatelessWidget {
  const AuthOrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final labelColor = isDark
        ? theme.colorScheme.onSurfaceVariant
        : theme.colorScheme.secondary;
    final lineColor = theme.colorScheme.surfaceContainerHighest;

    return Row(
      children: [
        Expanded(
          child: Divider(
            color: lineColor,
            thickness: AppSpacing.authDividerThickness,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(
            AppConstants.authOrDividerLabel,
            style: AppTypography.labelSm(color: labelColor),
          ),
        ),
        Expanded(
          child: Divider(
            color: lineColor,
            thickness: AppSpacing.authDividerThickness,
          ),
        ),
      ],
    );
  }
}
