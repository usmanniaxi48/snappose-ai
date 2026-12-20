import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../widgets/widgets.dart';

/// Create Account Screen (MIM-13)
/// Matches the Stitch "Create Account" layout using theme tokens and shared widgets.
class CreateAccountScreen extends StatefulWidget {
  final void Function(String name, String email, String password)?
  onCreateAccount;
  final VoidCallback? onGoogleSignIn;
  final VoidCallback? onSignInTap;

  const CreateAccountScreen({
    super.key,
    this.onCreateAccount,
    this.onGoogleSignIn,
    this.onSignInTap,
  });

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _termsAccepted = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleCreate() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (name.isEmpty) {
      _showMessage('Please enter your name');
      return;
    }
    if (email.isEmpty) {
      _showMessage('Please enter your email');
      return;
    }
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      _showMessage('Please enter a valid email address');
      return;
    }
    if (password.length < 8) {
      _showMessage('Password must be at least 8 characters');
      return;
    }
    if (password != confirmPassword) {
      _showMessage('Passwords do not match');
      return;
    }
    if (!_termsAccepted) {
      _showMessage('Please accept the Terms and Privacy notice');
      return;
    }

    widget.onCreateAccount?.call(name, email, password);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondaryTextColor = isDark
        ? theme.colorScheme.onSurfaceVariant
        : theme.colorScheme.secondary;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _CreateAccountHeader(subtitleColor: secondaryTextColor),
              const SizedBox(height: AppSpacing.md),
              AuthModeSwitcher(
                selectedMode: AuthMode.createAccount,
                onModeChanged: (mode) {
                  if (mode == AuthMode.signIn) {
                    widget.onSignInTap?.call();
                  }
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              // Full name
              AppTextField(
                controller: _nameController,
                labelText: AppConstants.fullNameFieldLabel,
                hintText: AppConstants.fullNameFieldHint,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                prefixIcon: Icon(
                  Icons.person_outline_rounded,
                  size: AppSpacing.guideIconMd,
                  color: secondaryTextColor,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              // Email
              AppTextField(
                controller: _emailController,
                labelText: AppConstants.emailFieldLabel,
                hintText: AppConstants.emailFieldHint,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                prefixIcon: Icon(
                  Icons.mail_outline_rounded,
                  size: AppSpacing.guideIconMd,
                  color: secondaryTextColor,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              // Password
              AppTextField(
                controller: _passwordController,
                labelText: AppConstants.passwordFieldLabel,
                hintText: AppConstants.createPasswordFieldHint,
                isPassword: true,
                textInputAction: TextInputAction.next,
                prefixIcon: Icon(
                  Icons.lock_outline_rounded,
                  size: AppSpacing.guideIconMd,
                  color: secondaryTextColor,
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: AppSpacing.md),
              // Confirm password
              AppTextField(
                controller: _confirmPasswordController,
                labelText: AppConstants.confirmPasswordFieldLabel,
                hintText: AppConstants.confirmPasswordFieldHint,
                isPassword: true,
                textInputAction: TextInputAction.done,
                prefixIcon: Icon(
                  Icons.lock_outline_rounded,
                  size: AppSpacing.guideIconMd,
                  color: secondaryTextColor,
                ),
                onSubmitted: (_) => _handleCreate(),
              ),
              const SizedBox(height: AppSpacing.md),
              // Password checklist card
              _PasswordChecklistCard(password: _passwordController.text),
              const SizedBox(height: AppSpacing.md),
              // Terms checkbox
              _TermsCheckbox(
                value: _termsAccepted,
                onChanged: (v) => setState(() => _termsAccepted = v ?? false),
                bodyColor: theme.colorScheme.onSurface,
                accentColor: AppColors.primaryCoral,
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                text: AppConstants.createAccountButtonLabel,
                height: AppSpacing.minTouchTarget,
                backgroundColor: AppColors.primaryCoral,
                textColor: AppColors.onPrimary,
                onPressed: _handleCreate,
              ),
              const SizedBox(height: AppSpacing.lg),
              const AuthOrDivider(),
              const SizedBox(height: AppSpacing.lg),
              SecondaryButton(
                text: AppConstants.continueWithGoogleLabel,
                icon: const GoogleLogoIcon(),
                height: AppSpacing.minTouchTarget,
                backgroundColor: theme.colorScheme.surfaceContainerLowest,
                borderColor: theme.colorScheme.surfaceContainerHigh,
                textColor: theme.colorScheme.onSurface,
                onPressed: widget.onGoogleSignIn ?? () {},
              ),
              const SizedBox(height: AppSpacing.lg),
              _CreateAccountFooter(
                promptColor: secondaryTextColor,
                onSignInTap: widget.onSignInTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Header
// ---------------------------------------------------------------------------

class _CreateAccountHeader extends StatelessWidget {
  final Color subtitleColor;

  const _CreateAccountHeader({required this.subtitleColor});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Container(
          width: AppSpacing.authEmblemContainerSize,
          height: AppSpacing.authEmblemContainerSize,
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerLow,
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(
                color: AppColors.subtleCardShadow,
                blurRadius: AppSpacing.sm,
                offset: Offset(0, AppSpacing.xs),
              ),
            ],
          ),
          child: const Center(
            child: AppLogo(
              height: AppSpacing.authEmblemLogoSize,
              showText: false,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          AppConstants.createAccountHeadline,
          textAlign: TextAlign.center,
          style: AppTypography.headlineLg(color: theme.colorScheme.onSurface),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          AppConstants.createAccountSubtitle,
          textAlign: TextAlign.center,
          style: AppTypography.bodyMd(color: subtitleColor),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Password checklist card (wraps existing widget in a tinted card)
// ---------------------------------------------------------------------------

class _PasswordChecklistCard extends StatelessWidget {
  final String password;

  const _PasswordChecklistCard({required this.password});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: AppSpacing.roundedCard,
      ),
      child: PasswordStrengthChecklist(password: password),
    );
  }
}

// ---------------------------------------------------------------------------
// Terms checkbox
// ---------------------------------------------------------------------------

class _TermsCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final Color bodyColor;
  final Color accentColor;

  const _TermsCheckbox({
    required this.value,
    required this.onChanged,
    required this.bodyColor,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: AppSpacing.roundedMd,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: AppSpacing.minTouchTarget,
              height: AppSpacing.minTouchTarget,
              child: Checkbox(
                value: value,
                onChanged: onChanged,
                activeColor: accentColor,
                shape: RoundedRectangleBorder(
                  borderRadius: AppSpacing.roundedSm,
                ),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: VisualDensity.compact,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Flexible(
              child: Text.rich(
                TextSpan(
                  style: AppTypography.bodyMd(color: bodyColor),
                  children: [
                    TextSpan(text: AppConstants.termsCheckboxLabel),
                    TextSpan(
                      text: AppConstants.termsLinkLabel,
                      style: AppTypography.labelMd(color: accentColor),
                    ),
                    TextSpan(text: AppConstants.termsAndLabel),
                    TextSpan(
                      text: AppConstants.privacyLinkLabel,
                      style: AppTypography.labelMd(color: accentColor),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Footer
// ---------------------------------------------------------------------------

class _CreateAccountFooter extends StatelessWidget {
  final Color promptColor;
  final VoidCallback? onSignInTap;

  const _CreateAccountFooter({required this.promptColor, this.onSignInTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppConstants.alreadyHaveAccountPrompt,
          style: AppTypography.bodyMd(color: promptColor),
        ),
        const SizedBox(width: AppSpacing.xs),
        InkWell(
          onTap: onSignInTap,
          borderRadius: AppSpacing.roundedSm,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xs,
              vertical: AppSpacing.xs,
            ),
            child: Text(
              AppConstants.signInLinkLabel,
              style: AppTypography.titleMd(color: AppColors.primaryCoral),
            ),
          ),
        ),
      ],
    );
  }
}
