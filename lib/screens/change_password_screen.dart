import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../widgets/widgets.dart';

/// Change Password Screen (MIM-22)
/// Matches the Stitch "Change Password" layout using theme tokens and shared widgets.
class ChangePasswordScreen extends StatefulWidget {
  final void Function(String newPassword)? onSave;

  const ChangePasswordScreen({super.key, this.onSave});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  static const int _minLength = 8;

  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _handleSave() {
    final current = _currentController.text;
    final next = _newController.text;
    final confirm = _confirmController.text;

    if (current.isEmpty) {
      setState(() => _errorText = 'Enter your current password.');
      return;
    }
    if (next.length < _minLength) {
      setState(
        () => _errorText =
            'New password must be at least $_minLength characters.',
      );
      return;
    }
    if (next != confirm) {
      setState(() => _errorText = 'New passwords do not match.');
      return;
    }

    setState(() => _errorText = null);
    widget.onSave?.call(next);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Password updated')));
    Navigator.maybePop(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final secondaryTextColor = isDark
        ? scheme.onSurfaceVariant
        : scheme.secondary;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Change password',
          style: AppTypography.titleMd(color: scheme.onSurface),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                controller: _currentController,
                labelText: 'Current password',
                hintText: 'Enter your current password',
                isPassword: true,
                textInputAction: TextInputAction.next,
                prefixIcon: Icon(
                  Icons.lock_outline_rounded,
                  size: AppSpacing.guideIconMd,
                  color: secondaryTextColor,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _newController,
                labelText: 'New password',
                hintText: 'At least 8 characters',
                isPassword: true,
                textInputAction: TextInputAction.next,
                prefixIcon: Icon(
                  Icons.key_outlined,
                  size: AppSpacing.guideIconMd,
                  color: secondaryTextColor,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _confirmController,
                labelText: 'Confirm new password',
                hintText: 'Re-enter new password',
                isPassword: true,
                textInputAction: TextInputAction.done,
                prefixIcon: Icon(
                  Icons.key_outlined,
                  size: AppSpacing.guideIconMd,
                  color: secondaryTextColor,
                ),
                onSubmitted: (_) => _handleSave(),
              ),
              if (_errorText != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  _errorText!,
                  style: AppTypography.labelSm(color: scheme.error),
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                text: 'Update password',
                height: AppSpacing.minTouchTarget,
                backgroundColor: AppColors.primaryCoral,
                textColor: AppColors.onPrimary,
                onPressed: _handleSave,
              ),
              const SizedBox(height: AppSpacing.sm),
              TextButton(
                onPressed: () => Navigator.maybePop(context),
                child: Text(
                  'Cancel',
                  style: AppTypography.titleMd(color: AppColors.primaryCoral),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
