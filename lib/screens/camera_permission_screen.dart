import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../widgets/widgets.dart';

/// Camera Permission Screen (MIM-23)
/// Matches the Stitch "Camera permission" layout.
class CameraPermissionScreen extends StatelessWidget {
  final VoidCallback? onAllow;
  final VoidCallback? onNotNow;

  const CameraPermissionScreen({super.key, this.onAllow, this.onNotNow});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final secondaryTextColor = isDark
        ? scheme.onSurfaceVariant
        : scheme.secondary;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => Navigator.maybePop(context),
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
              ),
              const Spacer(),
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: AppColors.primaryCoral.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.camera_alt_rounded,
                  size: 44,
                  color: AppColors.primaryCoral,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Allow camera access',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: scheme.onSurface,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'SnapPose needs your camera to show live pose guidance while you take photos.',
                textAlign: TextAlign.center,
                style: AppTypography.bodyMd(color: secondaryTextColor),
              ),
              const Spacer(),
              PrimaryButton(
                text: 'Allow camera',
                height: AppSpacing.minTouchTarget,
                backgroundColor: AppColors.primaryCoral,
                textColor: AppColors.onPrimary,
                onPressed: onAllow ?? () {},
              ),
              const SizedBox(height: AppSpacing.sm),
              TextButton(
                onPressed: onNotNow ?? () => Navigator.maybePop(context),
                child: Text(
                  'Not now',
                  style: AppTypography.titleMd(color: AppColors.primaryCoral),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}
