import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../widgets/widgets.dart';

/// Camera Screen Placeholder
/// Emulates the editorial viewfinder, pose guide HUD, and concentric capture trigger
class CameraScreen extends StatelessWidget {
  const CameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const AppLogo(height: 32),
        actions: [
          IconButton(
            icon: const Icon(Icons.flash_off_outlined),
            onPressed: () {},
            tooltip: 'Flash',
          ),
          IconButton(
            icon: const Icon(Icons.flip_camera_ios_outlined),
            onPressed: () {},
            tooltip: 'Flip Camera',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin),
          child: Column(
            children: [
              // Viewfinder Mock Container
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurfaceContainer : AppColors.lightSurfaceContainerLow,
                    borderRadius: AppSpacing.roundedCard,
                    border: Border.all(
                      color: theme.colorScheme.outlineVariant,
                      width: 1,
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Viewfinder Grid / Guide Lines
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Divider(color: Colors.white.withValues(alpha: 0.15), height: 1),
                          Divider(color: Colors.white.withValues(alpha: 0.15), height: 1),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          VerticalDivider(color: Colors.white.withValues(alpha: 0.15), width: 1),
                          VerticalDivider(color: Colors.white.withValues(alpha: 0.15), width: 1),
                        ],
                      ),
                      // Pose Guide Wireframe Placeholder
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.accessibility_new_rounded,
                            size: 140,
                            color: AppColors.primaryCoral.withValues(alpha: 0.7),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: AppSpacing.roundedPill,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.08),
                                  blurRadius: 16,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: AppColors.success,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                Text(
                                  'Tilt chin down 5°',
                                  style: AppTypography.annotation(color: AppColors.lightTextPrimary),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      // Floating Telemetry Chip (Top Left)
                      Positioned(
                        top: AppSpacing.md,
                        left: AppSpacing.md,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.45),
                            borderRadius: AppSpacing.roundedSm,
                          ),
                          child: Text(
                            '50mm • f/1.8 • 1/250s',
                            style: AppTypography.labelSm(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Camera Control Deck
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Preset Pose Carousel Trigger
                  IconButton(
                    iconSize: 28,
                    icon: const Icon(Icons.collections_bookmark_outlined),
                    onPressed: () {},
                    tooltip: 'Pose Presets',
                  ),
                  // Concentric Physical-Feel Shutter Button
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isDark ? Colors.white : AppColors.lightTextPrimary,
                          width: 3.5,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: const BoxDecoration(
                          color: AppColors.primaryCoral,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_rounded,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                  // Lighting & AI Assistant Options
                  IconButton(
                    iconSize: 28,
                    icon: const Icon(Icons.auto_awesome_outlined),
                    onPressed: () {},
                    tooltip: 'AI Pose Guidance',
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          ),
        ),
      ),
    );
  }
}
