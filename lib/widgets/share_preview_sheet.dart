import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import 'widgets.dart';

/// Opens the share preview bottom sheet (MIM-25).
/// Returns true when the user taps the Open button, otherwise null.
Future<bool?> showSharePreviewSheet(
  BuildContext context, {
  required IconData icon,
  required String platform,
  required String? caption,
  required List<String> hashtags,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusXl),
      ),
    ),
    builder: (_) => SharePreviewSheet(
      icon: icon,
      platform: platform,
      caption: caption,
      hashtags: hashtags,
    ),
  );
}

/// UI only: shows what will be shared. Real sharing comes later.
class SharePreviewSheet extends StatelessWidget {
  const SharePreviewSheet({
    super.key,
    required this.icon,
    required this.platform,
    required this.caption,
    required this.hashtags,
  });

  final IconData icon;
  final String platform;
  final String? caption;
  final List<String> hashtags;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasPreview = caption != null || hashtags.isNotEmpty;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: AppSpacing.guideShareIconSize,
                  height: AppSpacing.guideShareIconSize,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryCoral,
                  ),
                  child: Icon(
                    icon,
                    size: AppSpacing.guideIconMd,
                    color: AppColors.onPrimary,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    AppConstants.sharePreviewTitle(platform),
                    style: AppTypography.titleMd(color: scheme.onSurface),
                  ),
                ),
              ],
            ),
            if (hasPreview) ...[
              const SizedBox(height: AppSpacing.md),
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLow,
                  borderRadius: AppSpacing.roundedCard,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (caption != null)
                      Text(
                        caption!,
                        style: AppTypography.bodyMd(color: scheme.onSurface),
                      ),
                    if (caption != null && hashtags.isNotEmpty)
                      const SizedBox(height: AppSpacing.sm),
                    if (hashtags.isNotEmpty)
                      Text(
                        hashtags.join(' '),
                        style: AppTypography.labelSm(
                          color: AppColors.primaryCoral,
                        ),
                      ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(
              text: AppConstants.sharePreviewOpenLabel(platform),
              height: AppSpacing.minTouchTarget,
              backgroundColor: AppColors.primaryCoral,
              textColor: AppColors.onPrimary,
              onPressed: () => Navigator.pop(context, true),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                AppConstants.sharePreviewCancelLabel,
                style: AppTypography.titleMd(color: AppColors.primaryCoral),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
