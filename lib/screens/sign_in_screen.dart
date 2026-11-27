import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../widgets/widgets.dart';

/// Sign In Screen (MIM-12)
/// Matches the Stitch "Sign In" layout using theme tokens and shared widgets.
class SignInScreen extends StatefulWidget {
  final void Function(String email, String password)? onSignIn;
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

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleSignIn() {
    widget.onSignIn?.call(
      _emailController.text.trim(),
      _passwordController.text,
    );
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
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                text: AppConstants.signInButtonLabel,
                height: AppSpacing.minTouchTarget,
                backgroundColor: AppColors.primaryCoral,
                textColor: AppColors.onPrimary,
                onPressed: _handleSignIn,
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

  const _SignInFooter({
    required this.promptColor,
    this.onCreateAccountTap,
  });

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
