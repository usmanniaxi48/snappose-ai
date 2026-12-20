import 'dart:async';

import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../widgets/widgets.dart';

const int _maxFailedAttempts = 4;
const int _lockoutSeconds = 300;

/// Sign In Screen (MIM-12, lockout MIM-14)
/// Matches the Stitch "Sign In" layout using theme tokens and shared widgets.
/// onSignIn returns true when the login succeeds, false when it fails.
class SignInScreen extends StatefulWidget {
  final bool Function(String email, String password)? onSignIn;
  final VoidCallback? onGoogleSignIn;
  final VoidCallback? onForgotPasswordTap;
  final VoidCallback? onCreateAccountTap;

  const SignInScreen({
    super.key,
    this.onSignIn,
    this.onGoogleSignIn,
    this.onForgotPasswordTap,
    this.onCreateAccountTap,
  });

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  int _failedAttempts = 0;
  int _secondsLeft = 0;
  Timer? _lockTimer;

  bool get _isLocked => _secondsLeft > 0;

  @override
  void dispose() {
    _lockTimer?.cancel();
    _emailController.dispose();
    _passwordController.dispose();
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

  bool _isValidEmail(String value) {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value);
  }

  void _handleSignIn() {
    if (_isLocked) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty) {
      _showMessage('Please enter your email');
      return;
    }
    if (!_isValidEmail(email)) {
      _showMessage('Please enter a valid email address');
      return;
    }
    if (password.isEmpty) {
      _showMessage('Please enter your password');
      return;
    }

    final success = widget.onSignIn?.call(email, password) ?? false;

    if (success) {
      setState(() {
        _failedAttempts = 0;
      });
    } else {
      _registerFailedAttempt();
      _showMessage('Incorrect email or password');
    }
  }

  void _registerFailedAttempt() {
    _failedAttempts++;
    if (_failedAttempts >= _maxFailedAttempts) {
      _startLockout();
    }
  }

  void _startLockout() {
    _lockTimer?.cancel();
    setState(() {
      _secondsLeft = _lockoutSeconds;
    });
    _lockTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsLeft <= 1) {
        timer.cancel();
        setState(() {
          _secondsLeft = 0;
          _failedAttempts = 0;
        });
        return;
      }
      setState(() {
        _secondsLeft--;
      });
    });
  }

  String _formatCountdown(int totalSeconds) {
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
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
              _SignInHeader(subtitleColor: secondaryTextColor),
              const SizedBox(height: AppSpacing.md),
              AuthModeSwitcher(
                selectedMode: AuthMode.signIn,
                onModeChanged: (mode) {
                  if (mode == AuthMode.createAccount) {
                    widget.onCreateAccountTap?.call();
                  }
                },
              ),
              const SizedBox(height: AppSpacing.lg),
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
              AppTextField(
                controller: _passwordController,
                labelText: AppConstants.passwordFieldLabel,
                labelTrailing: InkWell(
                  onTap: widget.onForgotPasswordTap,
                  borderRadius: AppSpacing.roundedSm,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs,
                    ),
                    child: Text(
                      AppConstants.forgotPasswordLabel,
                      style: AppTypography.labelSm(color: secondaryTextColor),
                    ),
                  ),
                ),
                hintText: AppConstants.passwordFieldHint,
                isPassword: true,
                textInputAction: TextInputAction.done,
                prefixIcon: Icon(
                  Icons.lock_outline_rounded,
                  size: AppSpacing.guideIconMd,
                  color: secondaryTextColor,
                ),
                onSubmitted: (_) => _handleSignIn(),
              ),
              const SizedBox(height: AppSpacing.md),
              if (_isLocked) ...[
                _LockoutBanner(
                  message:
                      'Too many attempts. Try again in ${_formatCountdown(_secondsLeft)}.',
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              PrimaryButton(
                text: AppConstants.signInButtonLabel,
                height: AppSpacing.minTouchTarget,
                backgroundColor: AppColors.primaryCoral,
                textColor: AppColors.onPrimary,
                onPressed: _isLocked ? null : _handleSignIn,
              ),
              const SizedBox(height: AppSpacing.lg),
              _OrDivider(labelColor: secondaryTextColor),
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
              _SignInFooter(
                promptColor: secondaryTextColor,
                onCreateAccountTap: widget.onCreateAccountTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LockoutBanner extends StatelessWidget {
  final String message;

  const _LockoutBanner({required this.message});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: scheme.errorContainer,
        borderRadius: AppSpacing.roundedCard,
      ),
      child: Row(
        children: [
          Icon(
            Icons.access_time_rounded,
            size: AppSpacing.guideIconMd,
            color: scheme.onErrorContainer,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              message,
              style: AppTypography.bodyMd(color: scheme.onErrorContainer),
            ),
          ),
        ],
      ),
    );
  }
}

class _SignInHeader extends StatelessWidget {
  final Color subtitleColor;

  const _SignInHeader({required this.subtitleColor});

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
          AppConstants.signInWelcomeTitle,
          textAlign: TextAlign.center,
          style: AppTypography.displayMobile(
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          AppConstants.signInSubtitle,
          textAlign: TextAlign.center,
          style: AppTypography.bodyMd(color: subtitleColor),
        ),
      ],
    );
  }
}

class _OrDivider extends StatelessWidget {
  final Color labelColor;

  const _OrDivider({required this.labelColor});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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

class _SignInFooter extends StatelessWidget {
  final Color promptColor;
  final VoidCallback? onCreateAccountTap;

  const _SignInFooter({required this.promptColor, this.onCreateAccountTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppConstants.newHerePromptLabel,
          style: AppTypography.bodyMd(color: promptColor),
        ),
        const SizedBox(width: AppSpacing.xs),
        InkWell(
          onTap: onCreateAccountTap,
          borderRadius: AppSpacing.roundedSm,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xs,
              vertical: AppSpacing.xs,
            ),
            child: Text(
              AppConstants.createAccountLinkLabel,
              style: AppTypography.titleMd(color: AppColors.primaryCoral),
            ),
          ),
        ),
      ],
    );
  }
}
