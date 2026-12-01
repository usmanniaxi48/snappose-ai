import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';

/// Dimmed mock background layer for each step of the Guide walkthrough.
class GuideStepBackdrop extends StatelessWidget {
  final int stepIndex;

  const GuideStepBackdrop({super.key, required this.stepIndex});

  @override
  Widget build(BuildContext context) {
    if (stepIndex <= 1) {
      return _CameraViewfinderBackdrop(showGrid: stepIndex == 1);
    }
    if (stepIndex == 2) {
      return const _YourPhotoMockBackdrop();
    }
    return const _WriteCaptionMockBackdrop();
  }
}

/// Standing human pose wireframe painter used in Pose and Shutter guide steps.
class PoseSilhouettePainter extends CustomPainter {
  final Color color;
  final bool showCenterGuide;

  const PoseSilhouettePainter({
    required this.color,
    this.showCenterGuide = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppSpacing.guideStrokeThin
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cx = size.width / 2;
    canvas.drawCircle(
      Offset(cx, size.height * 0.12),
      size.width * 0.11,
      paint,
    );

    final neckTop = size.height * 0.18;
    final neckBottom = size.height * 0.21;
    canvas.drawLine(
      Offset(cx - size.width * 0.03, neckTop),
      Offset(cx - size.width * 0.03, neckBottom),
      paint,
    );
    canvas.drawLine(
      Offset(cx + size.width * 0.03, neckTop),
      Offset(cx + size.width * 0.03, neckBottom),
      paint,
    );

    final torso = Path()
      ..moveTo(cx - size.width * 0.18, size.height * 0.23)
      ..quadraticBezierTo(
        cx,
        size.height * 0.20,
        cx + size.width * 0.18,
        size.height * 0.23,
      )
      ..lineTo(cx + size.width * 0.14, size.height * 0.50)
      ..lineTo(cx - size.width * 0.14, size.height * 0.50)
      ..close();
    canvas.drawPath(torso, paint);

    final leftArm = Path()
      ..moveTo(cx - size.width * 0.18, size.height * 0.23)
      ..lineTo(cx - size.width * 0.23, size.height * 0.53)
      ..arcToPoint(
        Offset(cx - size.width * 0.17, size.height * 0.53),
        radius: Radius.circular(size.width * 0.03),
        clockwise: false,
      )
      ..lineTo(cx - size.width * 0.16, size.height * 0.45);
    canvas.drawPath(leftArm, paint);

    final rightArm = Path()
      ..moveTo(cx + size.width * 0.18, size.height * 0.23)
      ..lineTo(cx + size.width * 0.23, size.height * 0.53)
      ..arcToPoint(
        Offset(cx + size.width * 0.17, size.height * 0.53),
        radius: Radius.circular(size.width * 0.03),
        clockwise: true,
      )
      ..lineTo(cx + size.width * 0.16, size.height * 0.45);
    canvas.drawPath(rightArm, paint);

    final leftLeg = Path()
      ..moveTo(cx - size.width * 0.12, size.height * 0.50)
      ..lineTo(cx - size.width * 0.15, size.height * 0.94)
      ..arcToPoint(
        Offset(cx - size.width * 0.07, size.height * 0.94),
        radius: Radius.circular(size.width * 0.04),
        clockwise: false,
      )
      ..lineTo(cx - size.width * 0.02, size.height * 0.50);
    canvas.drawPath(leftLeg, paint);

    final rightLeg = Path()
      ..moveTo(cx + size.width * 0.12, size.height * 0.50)
      ..lineTo(cx + size.width * 0.15, size.height * 0.94)
      ..arcToPoint(
        Offset(cx + size.width * 0.07, size.height * 0.94),
        radius: Radius.circular(size.width * 0.04),
        clockwise: true,
      )
      ..lineTo(cx + size.width * 0.02, size.height * 0.50);
    canvas.drawPath(rightLeg, paint);

    if (showCenterGuide) {
      final guidePaint = Paint()
        ..color = color.withValues(alpha: 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1;
      canvas.drawLine(
        Offset(cx, size.height * 0.06),
        Offset(cx, size.height * 0.96),
        guidePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant PoseSilhouettePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.showCenterGuide != showCenterGuide;
  }
}

class _CameraViewfinderBackdrop extends StatelessWidget {
  final bool showGrid;

  const _CameraViewfinderBackdrop({required this.showGrid});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.guideBackdropTop,
            AppColors.guideBackdropBottom,
          ],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (showGrid) ...[
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Divider(
                  color: AppColors.onPrimary.withValues(alpha: 0.15),
                  height: 1,
                ),
                Divider(
                  color: AppColors.onPrimary.withValues(alpha: 0.15),
                  height: 1,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                VerticalDivider(
                  color: AppColors.onPrimary.withValues(alpha: 0.15),
                  width: 1,
                ),
                VerticalDivider(
                  color: AppColors.onPrimary.withValues(alpha: 0.15),
                  width: 1,
                ),
              ],
            ),
            CustomPaint(
              size: const Size(
                AppSpacing.guidePoseWidth,
                AppSpacing.guidePoseHeight,
              ),
              painter: PoseSilhouettePainter(
                color: AppColors.onPrimary.withValues(alpha: 0.25),
                showCenterGuide: true,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _YourPhotoMockBackdrop extends StatelessWidget {
  const _YourPhotoMockBackdrop();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.lightBackground,
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(
                    Icons.chevron_left,
                    color: AppColors.lightTextPrimary,
                  ),
                  Text(
                    AppConstants.guideYourPhotoTitle,
                    style: AppTypography.titleMd(
                      color: AppColors.lightTextPrimary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: AppColors.successContainer.withValues(alpha: 0.2),
                  borderRadius: AppSpacing.roundedInput,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      size: AppSpacing.md,
                      color: AppColors.success,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      AppConstants.guideSavedBannerText,
                      style: AppTypography.bodySm(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Container(
                width: double.infinity,
                height: AppSpacing.guideMockPhotoHeight,
                decoration: BoxDecoration(
                  color: AppColors.lightSurfaceContainerHigh,
                  borderRadius: AppSpacing.roundedXl,
                ),
                child: Icon(
                  Icons.portrait_outlined,
                  size: AppSpacing.guideMockPhotoIconSize,
                  color: AppColors.lightTextSecondary.withValues(alpha: 0.35),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              const Row(
                children: [
                  _MockActionTile(
                    icon: Icons.download_rounded,
                    label: AppConstants.guideSaveActionLabel,
                    color: AppColors.lightTextPrimary,
                  ),
                  SizedBox(width: AppSpacing.sm),
                  _MockActionTile(
                    icon: Icons.edit_outlined,
                    label: AppConstants.guideEditPromptActionLabel,
                    color: AppColors.lightTextPrimary,
                  ),
                  SizedBox(width: AppSpacing.sm),
                  _MockActionTile(
                    icon: Icons.delete_outline,
                    label: AppConstants.guideDiscardActionLabel,
                    color: AppColors.error,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MockActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _MockActionTile({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          color: AppColors.lightSurface,
          borderRadius: AppSpacing.roundedCard,
          border: Border.all(color: AppColors.lightDivider),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: AppSpacing.guideIconMd),
            const SizedBox(height: AppSpacing.xs),
            Text(label, style: AppTypography.bodySm(color: color)),
          ],
        ),
      ),
    );
  }
}

class _WriteCaptionMockBackdrop extends StatelessWidget {
  const _WriteCaptionMockBackdrop();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.lightBackground,
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(
                    Icons.chevron_left,
                    color: AppColors.lightTextPrimary,
                  ),
                  Text(
                    AppConstants.guideWriteCaptionTitle,
                    style: AppTypography.titleMd(
                      color: AppColors.lightTextPrimary,
                    ),
                  ),
                  Text(
                    AppConstants.guideCaptionCountHint,
                    style: AppTypography.bodySm(
                      color: AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Container(
                    width: AppSpacing.guideMockThumbnailSize,
                    height: AppSpacing.guideMockThumbnailSize,
                    decoration: BoxDecoration(
                      color: AppColors.lightSurfaceContainerHigh,
                      borderRadius: AppSpacing.roundedInput,
                    ),
                    child: const Icon(
                      Icons.image_outlined,
                      color: AppColors.lightTextSecondary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.lightSurface,
                        borderRadius: AppSpacing.roundedInput,
                        border: Border.all(color: AppColors.lightDivider),
                      ),
                      child: Text(
                        AppConstants.guidePromptInputHint,
                        style: AppTypography.bodyMd(
                          color: AppColors.lightTextSecondary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                AppConstants.guidePlatformHeading,
                style: AppTypography.labelSm(
                  color: AppColors.lightTextSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              const Wrap(
                spacing: AppSpacing.xs,
                children: [
                  _MockChip(
                    label: AppConstants.guidePlatformInstagram,
                    selected: true,
                  ),
                  _MockChip(label: AppConstants.guidePlatformTikTok),
                  _MockChip(label: AppConstants.guidePlatformLinkedIn),
                  _MockChip(label: AppConstants.guidePlatformFacebook),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                AppConstants.guideToneHeading,
                style: AppTypography.labelSm(
                  color: AppColors.lightTextSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              const Wrap(
                spacing: AppSpacing.xs,
                children: [
                  _MockChip(
                    label: AppConstants.guideToneCasual,
                    selected: true,
                  ),
                  _MockChip(label: AppConstants.guideToneProfessional),
                  _MockChip(label: AppConstants.guideToneFunny),
                  _MockChip(label: AppConstants.guideToneAesthetic),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.lightSurface,
                  borderRadius: AppSpacing.roundedCard,
                  border: Border.all(color: AppColors.lightDivider),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppConstants.guideSampleCaption,
                      style: AppTypography.bodyMd(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    const Wrap(
                      spacing: AppSpacing.xs,
                      children: [
                        _MockHashtag(
                          label: AppConstants.guideSampleHashtagGoldenHour,
                        ),
                        _MockHashtag(
                          label: AppConstants.guideSampleHashtagCityStrolls,
                        ),
                        _MockHashtag(
                          label: AppConstants.guideSampleHashtagWeekend,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MockChip extends StatelessWidget {
  final String label;
  final bool selected;

  const _MockChip({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: selected ? AppColors.lightTextPrimary : AppColors.lightSurface,
        borderRadius: AppSpacing.roundedPill,
        border: Border.all(
          color: selected ? AppColors.lightTextPrimary : AppColors.lightDivider,
        ),
      ),
      child: Text(
        label,
        style: AppTypography.bodySm(
          color: selected ? AppColors.onPrimary : AppColors.lightTextPrimary,
        ),
      ),
    );
  }
}

class _MockHashtag extends StatelessWidget {
  final String label;

  const _MockHashtag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.guideTagBlueBg,
        borderRadius: AppSpacing.roundedSm,
      ),
      child: Text(
        label,
        style: AppTypography.labelSm(color: AppColors.guideTagBlueText),
      ),
    );
  }
}
