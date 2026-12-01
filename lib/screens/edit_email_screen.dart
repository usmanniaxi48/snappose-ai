import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../widgets/widgets.dart';
import 'forgot_password_screen.dart';

/// Edit Email Screen (MIM-21)
/// Matches the Stitch "Edit Email" layout using theme tokens and shared widgets.
class EditEmailScreen extends StatefulWidget {
  final String currentEmail;
  final void Function(String newEmail)? onSave;

  const EditEmailScreen({
    super.key,
    this.currentEmail = 'memoona@example.com',
    this.onSave,
  });

  @override
  State<EditEmailScreen> createState() => _EditEmailScreenState();
}

class _EditEmailScreenState extends State<EditEmailScreen> {
  final _newEmailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _newEmailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleSend() {
    final newEmail = _newEmailController.text.trim();
    final isValid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(newEmail);

    if (!isValid) {
      setState(() => _errorText = 'Enter a valid email address.');
      return;
    }
    if (_passwordController.text.isEmpty) {
      setState(() => _errorText = 'Enter your password to confirm.');
      return;
    }

    setState(() => _errorText = null);
    widget.onSave?.call(newEmail);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Verification link sent')));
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

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Edit email',
          style: AppTypography.titleMd(color: scheme.onSurface),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Change email',
                style: AppTypography.titleMd(color: scheme.onSurface),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'We will send a verification link to your new email.',
                style: AppTypography.bodyMd(color: secondaryTextColor),
              ),
              const SizedBox(height: AppSpacing.lg),
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLow,
                  borderRadius: AppSpacing.roundedCard,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Current email',
                      style: AppTypography.labelSm(color: secondaryTextColor),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      widget.currentEmail,
                      style: AppTypography.bodyMd(color: scheme.onSurface),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                controller: _newEmailController,
                labelText: 'New email',
                hintText: 'new.email@example.com',
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                prefixIcon: Icon(
                  Icons.mail_outline_rounded,
                  size: AppSpacing.guideIconMd,
                  color: secondaryTextColor,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _passwordController,
                labelText: 'Password',
                labelTrailing: InkWell(
                  onTap: _openForgotPassword,
                  borderRadius: AppSpacing.roundedSm,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs,
                    ),
                    child: Text(
                      'Forgot?',
                      style: AppTypography.labelSm(color: secondaryTextColor),
                    ),
                  ),
                ),
                hintText: 'Enter your password to confirm.',
                isPassword: true,
                textInputAction: TextInputAction.done,
                prefixIcon: Icon(
                  Icons.lock_outline_rounded,
                  size: AppSpacing.guideIconMd,
                  color: secondaryTextColor,
                ),
                onSubmitted: (_) => _handleSend(),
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
                text: 'Send verification link',
                height: AppSpacing.minTouchTarget,
                backgroundColor: AppColors.primaryCoral,
                textColor: AppColors.onPrimary,
                onPressed: _handleSend,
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
