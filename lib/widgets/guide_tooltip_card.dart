import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';

/// Direction the tooltip pointer beak faces.
enum GuideTooltipPointerDirection { up, down }

/// Horizontal alignment of the tooltip pointer beak.
enum GuideTooltipPointerAlignment { left, center }

/// Floating white callout card with a directional pointer beak used in
/// the walkthrough guide overlay.
class GuideTooltipCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final GuideTooltipPointerDirection pointerDirection;
  final GuideTooltipPointerAlignment pointerAlignment;

  const GuideTooltipCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.pointerDirection = GuideTooltipPointerDirection.up,
    this.pointerAlignment = GuideTooltipPointerAlignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final beak = _TooltipBeak(direction: pointerDirection);
    final alignedBeak = pointerAlignment == GuideTooltipPointerAlignment.left
        ? Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.guideTooltipLeftBeakOffset,
              ),
              child: beak,
            ),
          )
        : Center(child: beak);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (pointerDirection == GuideTooltipPointerDirection.up) alignedBeak,
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.lightSurface,
            borderRadius: AppSpacing.roundedCard,
            boxShadow: const [
              BoxShadow(
                color: AppColors.guideCardShadow,
                blurRadius: AppSpacing.lg,
                offset: Offset(0, AppSpacing.sm),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: AppSpacing.guideTooltipIconSize,
                height: AppSpacing.guideTooltipIconSize,
                decoration: BoxDecoration(
                  color: AppColors.primaryCoral.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: AppSpacing.guideIconMd,
                  color: AppColors.primaryCoral,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: AppTypography.titleMd(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      description,
                      style: AppTypography.bodyMd(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (pointerDirection == GuideTooltipPointerDirection.down) alignedBeak,
      ],
    );
  }
}

class _TooltipBeak extends StatelessWidget {
  final GuideTooltipPointerDirection direction;

  const _TooltipBeak({required this.direction});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(
        AppSpacing.guideTooltipBeakSize,
        AppSpacing.sm,
      ),
      painter: _BeakPainter(
        color: AppColors.lightSurface,
        pointUp: direction == GuideTooltipPointerDirection.up,
      ),
    );
  }
}

class _BeakPainter extends CustomPainter {
  final Color color;
  final bool pointUp;

  const _BeakPainter({required this.color, required this.pointUp});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    if (pointUp) {
      path
        ..moveTo(0, size.height)
        ..lineTo(size.width / 2, 0)
        ..lineTo(size.width, size.height)
        ..close();
    } else {
      path
        ..moveTo(0, 0)
        ..lineTo(size.width / 2, size.height)
        ..lineTo(size.width, 0)
        ..close();
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _BeakPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.pointUp != pointUp;
  }
}
