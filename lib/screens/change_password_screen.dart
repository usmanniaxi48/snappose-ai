import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../widgets/widgets.dart';
import 'forgot_password_screen.dart';

/// Change Password Screen (MIM-22)
/// Matches the Stitch "Change Password" layout using theme tokens and shared widgets.
class ChangePasswordScreen extends StatefulWidget {
  final void Function(String newPassword)? onSave;

  const ChangePasswordScreen({super.key, this.onSave});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _Requirement {
  final String label;
  final bool met;

  const _Requirement(this.label, this.met);
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _newController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  List<_Requirement> get _requirements {
    final text = _newController.text;
    return [
      _Requirement('At least 8 characters', text.length >= 8),
      _Requirement('One capital letter', RegExp(r'[A-Z]').hasMatch(text)),
      _Requirement('One lowercase letter', RegExp(r'[a-z]').hasMatch(text)),
      _Requirement('One number', RegExp(r'[0-9]').hasMatch(text)),
      _Requirement('One symbol (@ # \$ %)', RegExp(r'[@#$%]').hasMatch(text)),
    ];
  }

  int get _metCount => _requirements.where((r) => r.met).length;

  String get _strengthLabel {
    final score = _metCount;
    if (score <= 1) return 'Weak';
    if (score <= 3) return 'Fair';
    if (score == 4) return 'Good';
    return 'Strong';
  }

  void _handleSave() {
    if (_currentController.text.isEmpty) {
      setState(() => _errorText = 'Enter your current password.');
      return;
    }
    if (_requirements.any((r) => !r.met)) {
      setState(
        () => _errorText = 'New password does not meet all requirements.',
      );
      return;
    }
    if (_newController.text != _confirmController.text) {
      setState(() => _errorText = 'New passwords do not match.');
      return;
    }

    setState(() => _errorText = null);
    widget.onSave?.call(_newController.text);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Password updated')));
    Navigator.maybePop(context);
  }

  void _openForgotPassword() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => ForgotPasswordScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final secondaryTextColor = isDark
        ? scheme.onSurfaceVariant
        : scheme.secondary;
    final hasText = _newController.text.isNotEmpty;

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
                labelTrailing: InkWell(
                  onTap: _openForgotPassword,
                  borderRadius: AppSpacing.roundedSm,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs,
                    ),
                    child: Text(
                      'Forgot it?',
                      style: AppTypography.labelSm(color: secondaryTextColor),
                    ),
                  ),
                ),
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
              if (hasText) ...[
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Text(
                      'Password strength',
                      style: AppTypography.labelSm(color: secondaryTextColor),
                    ),
                    const Spacer(),
                    Text(
                      _strengthLabel,
                      style: AppTypography.labelSm(
                        color: AppColors.primaryCoral,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                LinearProgressIndicator(
                  value: _metCount / 5,
                  minHeight: 6,
                  color: AppColors.primaryCoral,
                  backgroundColor: scheme.surfaceContainerHighest,
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLow,
                  borderRadius: AppSpacing.roundedCard,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SECURITY REQUIREMENTS',
                      style: AppTypography.labelSm(color: secondaryTextColor),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    for (final requirement in _requirements)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                        child: Row(
                          children: [
                            Icon(
                              requirement.met
                                  ? Icons.check_circle_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              size: AppSpacing.guideIconMd,
                              color: requirement.met
                                  ? AppColors.primaryCoral
                                  : secondaryTextColor,
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Text(
                              requirement.label,
                              style: AppTypography.bodyMd(
                                color: scheme.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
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
