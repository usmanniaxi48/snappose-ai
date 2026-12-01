import 'dart:ui';

import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../widgets/widgets.dart';

/// Guide Walkthrough Screen (MIM-11)
/// Four-step interactive overlay: Pose, Shutter, Save, and Share.
class GuideScreen extends StatefulWidget {
  final VoidCallback? onCompleted;
  final VoidCallback? onSkip;

  const GuideScreen({super.key, this.onCompleted, this.onSkip});

  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  int _stepIndex = 0;

  bool get _isLastStep => _stepIndex == AppConstants.guideTotalSteps - 1;

  void _handleNext() {
    if (_isLastStep) {
      widget.onCompleted?.call();
      return;
    }
    setState(() {
      _stepIndex++;
    });
  }

  void _handleSkip() {
    (widget.onSkip ?? widget.onCompleted)?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.guideBackdropBottom,
      body: Stack(
        fit: StackFit.expand,
        children: [
          GuideStepBackdrop(stepIndex: _stepIndex),
          BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: _stepIndex >= 2 ? AppSpacing.guideBlurSigma : 0,
              sigmaY: _stepIndex >= 2 ? AppSpacing.guideBlurSigma : 0,
            ),
            child: ColoredBox(
              color: _stepIndex >= 2
                  ? AppColors.guideScrimHeavy
                  : AppColors.guideScrimDark,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenMargin,
              ),
              child: Column(
                children: [
                  _GuideHeader(stepIndex: _stepIndex, onSkip: _handleSkip),
                  Expanded(child: _GuideStepBody(stepIndex: _stepIndex)),
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                    child: PrimaryButton(
                      text: _isLastStep
                          ? AppConstants.guideGotItLabel
                          : AppConstants.guideNextLabel,
                      backgroundColor: AppColors.primaryCoral,
                      textColor: AppColors.onPrimary,
                      onPressed: _handleNext,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GuideHeader extends StatelessWidget {
  final int stepIndex;
  final VoidCallback onSkip;

  const _GuideHeader({required this.stepIndex, required this.onSkip});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.guideHeaderTopPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            AppConstants.guideStepLabel(stepIndex + 1),
            style: AppTypography.labelMd(color: AppColors.guideStepMutedText),
          ),
          _ProgressDots(activeIndex: stepIndex),
          TextButton(
            onPressed: onSkip,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.guideStepMutedText,
              minimumSize: const Size(
                AppSpacing.minTouchTarget,
                AppSpacing.minTouchTarget,
              ),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            ),
            child: Text(
              AppConstants.guideSkipLabel,
              style: AppTypography.bodyMd(color: AppColors.guideStepMutedText),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressDots extends StatelessWidget {
  final int activeIndex;

  const _ProgressDots({required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(AppConstants.guideTotalSteps, (index) {
        final isActive = index == activeIndex;
        return AnimatedContainer(
          duration: AppConstants.splashTransitionDuration,
          margin: const EdgeInsets.symmetric(
            horizontal: AppSpacing.guideDotGap,
          ),
          width: isActive
              ? AppSpacing.guideActiveDotWidth
              : AppSpacing.guideDotSize,
          height: AppSpacing.guideDotSize,
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.primaryCoral
                : AppColors.onPrimary.withValues(alpha: 0.3),
            borderRadius: AppSpacing.roundedPill,
          ),
        );
      }),
    );
  }
}

class _GuideStepBody extends StatelessWidget {
  final int stepIndex;

  const _GuideStepBody({required this.stepIndex});

  @override
  Widget build(BuildContext context) {
    switch (stepIndex) {
      case 0:
        return const _PoseStepContent();
      case 1:
        return const _ShutterStepContent();
      case 2:
        return const _SaveStepContent();
      default:
        return const _ShareStepContent();
    }
  }
}

class _PoseStepContent extends StatelessWidget {
  const _PoseStepContent();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        CustomPaint(
          size: const Size(
            AppSpacing.guidePoseWidth,
            AppSpacing.guidePoseHeight,
          ),
          painter: PoseSilhouettePainter(
            color: AppColors.onPrimary.withValues(alpha: 0.45),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          child: GuideTooltipCard(
            icon: Icons.accessibility_new_rounded,
            title: AppConstants.guidePoseTitle,
            description: AppConstants.guidePoseDescription,
            pointerDirection: GuideTooltipPointerDirection.up,
            pointerAlignment: GuideTooltipPointerAlignment.center,
          ),
        ),
      ],
    );
  }
}

class _ShutterStepContent extends StatelessWidget {
  const _ShutterStepContent();

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          child: GuideTooltipCard(
            icon: Icons.photo_camera_outlined,
            title: AppConstants.guideShutterTitle,
            description: AppConstants.guideShutterDescription,
            pointerDirection: GuideTooltipPointerDirection.down,
            pointerAlignment: GuideTooltipPointerAlignment.center,
          ),
        ),
        SizedBox(height: AppSpacing.md),
        _SpotlightShutterButton(),
        SizedBox(height: AppSpacing.lg),
      ],
    );
  }
}

class _SaveStepContent extends StatelessWidget {
  const _SaveStepContent();

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SpotlightSaveButton(),
        SizedBox(height: AppSpacing.sm),
        GuideTooltipCard(
          icon: Icons.download_rounded,
          title: AppConstants.guideSaveTitle,
          description: AppConstants.guideSaveDescription,
          pointerDirection: GuideTooltipPointerDirection.up,
          pointerAlignment: GuideTooltipPointerAlignment.left,
        ),
        SizedBox(height: AppSpacing.lg),
      ],
    );
  }
}

class _ShareStepContent extends StatelessWidget {
  const _ShareStepContent();

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        _SpotlightShareBar(),
        SizedBox(height: AppSpacing.sm),
        GuideTooltipCard(
          icon: Icons.share_outlined,
          title: AppConstants.guideShareTitle,
          description: AppConstants.guideShareDescription,
          pointerDirection: GuideTooltipPointerDirection.up,
          pointerAlignment: GuideTooltipPointerAlignment.center,
        ),
        SizedBox(height: AppSpacing.lg),
      ],
    );
  }
}

class _SpotlightShutterButton extends StatelessWidget {
  const _SpotlightShutterButton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSpacing.guideShutterHaloSize,
      height: AppSpacing.guideShutterHaloSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: AppSpacing.guideShutterHaloSize,
            height: AppSpacing.guideShutterHaloSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryCoral.withValues(alpha: 0.16),
              border: Border.all(
                color: AppColors.onPrimary.withValues(alpha: 0.25),
                width: AppSpacing.guideStrokeThin,
              ),
            ),
          ),
          Container(
            width: AppSpacing.guideShutterOuterSize,
            height: AppSpacing.guideShutterOuterSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.onPrimary,
                width: AppSpacing.guideStrokeRing,
              ),
            ),
            alignment: Alignment.center,
            child: Container(
              width: AppSpacing.guideShutterInnerSize,
              height: AppSpacing.guideShutterInnerSize,
              decoration: const BoxDecoration(
                color: AppColors.primaryCoral,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpotlightSaveButton extends StatelessWidget {
  const _SpotlightSaveButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSpacing.guideSaveButtonWidth,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.lightSurface,
        borderRadius: AppSpacing.roundedCard,
        border: Border.all(
          color: AppColors.onPrimary.withValues(alpha: 0.45),
          width: AppSpacing.guideStrokeRing,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.guideCardShadow,
            blurRadius: AppSpacing.lg,
            offset: Offset(0, AppSpacing.sm),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.download_rounded,
            size: AppSpacing.lg,
            color: AppColors.lightTextPrimary,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            AppConstants.guideSaveActionLabel,
            style: AppTypography.labelMd(color: AppColors.lightTextPrimary),
          ),
        ],
      ),
    );
  }
}

class _SpotlightShareBar extends StatelessWidget {
  const _SpotlightShareBar();

  static const List<({IconData icon, String label})> _shareOptions = [
    (icon: Icons.camera_alt_outlined, label: 'Insta'),
    (icon: Icons.music_note_rounded, label: 'TikTok'),
    (icon: Icons.work_outline_rounded, label: 'LinkedIn'),
    (icon: Icons.public_rounded, label: 'FB'),
    (icon: Icons.chat_bubble_outline_rounded, label: 'Chat'),
    (icon: Icons.more_horiz_rounded, label: 'More'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.lightSurface,
        borderRadius: AppSpacing.roundedCard,
        border: Border.all(
          color: AppColors.onPrimary.withValues(alpha: 0.35),
          width: AppSpacing.guideStrokeThin,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.guideCardShadow,
            blurRadius: AppSpacing.lg,
            offset: Offset(0, AppSpacing.sm),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: _shareOptions.map((option) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: AppSpacing.guideShareIconSize,
                height: AppSpacing.guideShareIconSize,
                decoration: BoxDecoration(
                  color: AppColors.lightBackground,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.lightDivider),
                ),
                child: Icon(
                  option.icon,
                  size: AppSpacing.guideIconMd,
                  color: AppColors.lightTextPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                option.label,
                style: AppTypography.labelMd(color: AppColors.lightTextPrimary),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
