import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';

/// Password Strength Checklist
/// Validates length (8+), uppercase, lowercase, numbers, and special characters
class PasswordStrengthChecklist extends StatelessWidget {
  final String password;

  const PasswordStrengthChecklist({
    super.key,
    required this.password,
  });

  bool get hasMinLength => password.length >= 8;
  bool get hasUppercase => password.contains(RegExp(r'[A-Z]'));
  bool get hasLowercase => password.contains(RegExp(r'[a-z]'));
  bool get hasDigit => password.contains(RegExp(r'[0-9]'));
  bool get hasSpecialChar => password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

  int get metCount {
    int count = 0;
    if (hasMinLength) count++;
    if (hasUppercase) count++;
    if (hasLowercase) count++;
    if (hasDigit) count++;
    if (hasSpecialChar) count++;
    return count;
  }

  Color _getStrengthColor() {
    if (metCount <= 2) return AppColors.error;
    if (metCount <= 4) return AppColors.warning;
    return AppColors.success;
  }

  String _getStrengthLabel() {
    if (password.isEmpty) return 'Enter a password';
    if (metCount <= 2) return 'Weak';
    if (metCount <= 4) return 'Good';
    return 'Strong';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final strengthColor = _getStrengthColor();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Password strength:',
              style: AppTypography.labelSm(color: theme.colorScheme.onSurfaceVariant),
            ),
            Text(
              _getStrengthLabel(),
              style: AppTypography.labelSm(color: password.isEmpty ? theme.colorScheme.onSurfaceVariant : strengthColor),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        ClipRRect(
          borderRadius: AppSpacing.roundedSm,
          child: LinearProgressIndicator(
            value: password.isEmpty ? 0 : metCount / 5,
            backgroundColor: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
            valueColor: AlwaysStoppedAnimation<Color>(strengthColor),
            minHeight: 4,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _buildItem('At least 8 characters', hasMinLength, theme),
        const SizedBox(height: 4),
        _buildItem('Contains an uppercase letter (A-Z)', hasUppercase, theme),
        const SizedBox(height: 4),
        _buildItem('Contains a lowercase letter (a-z)', hasLowercase, theme),
        const SizedBox(height: 4),
        _buildItem('Contains a number (0-9)', hasDigit, theme),
        const SizedBox(height: 4),
        _buildItem('Contains a special character (!@#\$%^&*)', hasSpecialChar, theme),
      ],
    );
  }

  Widget _buildItem(String label, bool isMet, ThemeData theme) {
    final activeColor = AppColors.success;
    final inactiveColor = theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5);

    return Row(
      children: [
        Icon(
          isMet ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
          size: 16,
          color: isMet ? activeColor : inactiveColor,
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            label,
            style: AppTypography.bodySm(
              color: isMet ? theme.colorScheme.onSurface : inactiveColor,
            ),
          ),
        ),
      ],
    );
  }
}
