import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';

/// SnapPose AI Brand Logo
/// Renders assets/images/logo.png with optional brand text
class AppLogo extends StatelessWidget {
  final double height;
  final double? width;
  final bool showText;

  const AppLogo({
    super.key,
    this.height = 36.0,
    this.width,
    this.showText = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          AppConstants.logoAssetPath,
          height: height,
          width: width ?? height,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            // Graceful fallback if asset fails to load
            return Container(
              height: height,
              width: width ?? height,
              decoration: const BoxDecoration(
                color: AppColors.primaryCoral,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.camera_alt_outlined,
                color: AppColors.onPrimary,
                size: 20,
              ),
            );
          },
        ),
        if (showText) ...[
          const SizedBox(width: AppSpacing.sm),
          RichText(
            text: TextSpan(
              text: AppConstants.brandPrefix,
              style: AppTypography.headlineSm(
                color: theme.colorScheme.onSurface,
              ),
              children: [
                TextSpan(
                  text: AppConstants.brandSuffix,
                  style: AppTypography.headlineSm(
                    color: AppColors.primaryCoral,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
