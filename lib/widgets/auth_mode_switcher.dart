import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';

/// Auth mode options for the segmented pill switcher.
enum AuthMode { signIn, createAccount }

/// Pill-shaped segmented switcher toggling between Sign in and Create account.
class AuthModeSwitcher extends StatelessWidget {
  final AuthMode selectedMode;
  final ValueChanged<AuthMode>? onModeChanged;

  const AuthModeSwitcher({
    super.key,
    required this.selectedMode,
    this.onModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final inactiveTextColor = isDark
        ? theme.colorScheme.onSurfaceVariant
        : theme.colorScheme.secondary;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: AppSpacing.roundedPill,
      ),
      child: Row(
        children: [
          _AuthModeTab(
            label: AppConstants.signInTabLabel,
            isSelected: selectedMode == AuthMode.signIn,
            inactiveTextColor: inactiveTextColor,
            onTap: () => onModeChanged?.call(AuthMode.signIn),
          ),
          _AuthModeTab(
            label: AppConstants.createAccountTabLabel,
            isSelected: selectedMode == AuthMode.createAccount,
            inactiveTextColor: inactiveTextColor,
            onTap: () => onModeChanged?.call(AuthMode.createAccount),
          ),
        ],
      ),
    );
  }
}

class _AuthModeTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color inactiveTextColor;
  final VoidCallback onTap;

  const _AuthModeTab({
    required this.label,
    required this.isSelected,
    required this.inactiveTextColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: AppConstants.splashTransitionDuration,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          decoration: BoxDecoration(
            color: isSelected
                ? theme.colorScheme.surfaceContainerLowest
                : Colors.transparent,
            borderRadius: AppSpacing.roundedPill,
            boxShadow: isSelected
                ? const [
                    BoxShadow(
                      color: AppColors.subtleCardShadow,
                      blurRadius: AppSpacing.sm,
                      offset: Offset(0, 1),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppTypography.labelMd(
              color: isSelected ? theme.colorScheme.onSurface : inactiveTextColor,
            ),
          ),
        ),
      ),
    );
  }
}
