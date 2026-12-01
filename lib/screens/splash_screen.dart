import 'dart:async';

import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../widgets/widgets.dart';

/// Splash Screen (MIM-10)
/// Displays the SnapPose AI brand lockup, then calls onCompleted.
/// main.dart decides what comes next (Sign in or the app).
class SplashScreen extends StatefulWidget {
  final Duration duration;
  final VoidCallback? onCompleted;

  const SplashScreen({
    super.key,
    this.duration = AppConstants.splashDuration,
    this.onCompleted,
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _navigationTimer = Timer(widget.duration, _handleNavigation);
  }

  void _handleNavigation() {
    if (!mounted) return;
    widget.onCompleted?.call();
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final taglineColor = isDark
        ? theme.colorScheme.onSurfaceVariant
        : theme.colorScheme.secondary;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenMargin,
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppLogo(
                  height: AppSpacing.splashLogoSize,
                  showText: false,
                ),
                const SizedBox(height: AppSpacing.lg),
                const _BrandWordmark(),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  AppConstants.appTagline,
                  textAlign: TextAlign.center,
                  style: AppTypography.bodyMd(color: taglineColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandWordmark extends StatelessWidget {
  const _BrandWordmark();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          AppConstants.brandWordmark,
          style: AppTypography.displayMobile(
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Text(
          AppConstants.brandSuffix,
          style: AppTypography.displayMobileAccent(
            color: AppColors.primaryCoral,
          ),
        ),
      ],
    );
  }
}
