import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../widgets/widgets.dart';

/// Gallery Screen Placeholder
/// Displays mock photoshoot sessions and photo cards
class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final mockPhotos = [
      {'title': 'Editorial Natural Light', 'tag': 'Golden Hour', 'match': '96% Match'},
      {'title': 'Graduation Bouquet Portrait', 'tag': 'Full Body', 'match': '92% Match'},
      {'title': 'Studio Monograph Pose', 'tag': 'Seated Casual', 'match': '88% Match'},
      {'title': 'Candid Outdoor Framing', 'tag': 'Street Style', 'match': '94% Match'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const AppLogo(height: 32),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: () {},
            tooltip: 'Search gallery',
          ),
          IconButton(
            icon: const Icon(Icons.filter_list_rounded),
            onPressed: () {},
            tooltip: 'Filter',
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          children: [
            Text(
              'Your Studio Gallery',
              style: AppTypography.headlineLg(color: theme.colorScheme.onSurface),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Saved poses, matched photos, and AI directed sessions',
              style: AppTypography.bodyMd(color: theme.colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.lg),
            // Mock Photo Cards Grid / List
            ...mockPhotos.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Card Header with Status Badge
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.successContainer.withValues(alpha: 0.15),
                                borderRadius: AppSpacing.roundedSm,
                              ),
                              child: Text(
                                item['match']!,
                                style: AppTypography.labelSm(color: AppColors.success),
                              ),
                            ),
                            Text(
                              item['tag']!,
                              style: AppTypography.labelSm(color: theme.colorScheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        // Mock Photo Canvas Placeholder
                        Container(
                          height: 140,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerHighest,
                            borderRadius: AppSpacing.roundedInput,
                          ),
                          child: Center(
                            child: Icon(
                              Icons.photo_camera_back_outlined,
                              size: 48,
                              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          item['title']!,
                          style: AppTypography.headlineSm(color: theme.colorScheme.onSurface),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Row(
                          children: [
                            Expanded(
                              child: SecondaryButton(
                                text: 'Review Pose',
                                height: 40,
                                onPressed: () {},
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: PrimaryButton(
                                text: 'Share',
                                height: 40,
                                onPressed: () {},
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
