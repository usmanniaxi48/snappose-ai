import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';

/// Gallery Screen (MIM-19)
/// Matches the Stitch "15 Gallery" layout: filter chips and a photo grid.
enum _GalleryFilter { all, withCaption, edited, favorites }

class _GalleryPhoto {
  final int id;
  final bool hasCaption;
  final bool edited;
  final bool favorite;

  const _GalleryPhoto({
    required this.id,
    this.hasCaption = false,
    this.edited = false,
    this.favorite = false,
  });
}

const List<_GalleryPhoto> _photos = [
  _GalleryPhoto(id: 1, hasCaption: true, favorite: true),
  _GalleryPhoto(id: 2, edited: true),
  _GalleryPhoto(id: 3, hasCaption: true),
  _GalleryPhoto(id: 4),
  _GalleryPhoto(id: 5, edited: true, favorite: true),
  _GalleryPhoto(id: 6, hasCaption: true, edited: true),
  _GalleryPhoto(id: 7),
  _GalleryPhoto(id: 8, favorite: true),
  _GalleryPhoto(id: 9, hasCaption: true),
  _GalleryPhoto(id: 10, edited: true),
  _GalleryPhoto(id: 11),
  _GalleryPhoto(id: 12, hasCaption: true, favorite: true),
];

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  _GalleryFilter _filter = _GalleryFilter.all;

  bool _matches(_GalleryPhoto photo) {
    switch (_filter) {
      case _GalleryFilter.all:
        return true;
      case _GalleryFilter.withCaption:
        return photo.hasCaption;
      case _GalleryFilter.edited:
        return photo.edited;
      case _GalleryFilter.favorites:
        return photo.favorite;
    }
  }

  String _filterLabel(_GalleryFilter filter) {
    switch (filter) {
      case _GalleryFilter.all:
        return 'All';
      case _GalleryFilter.withCaption:
        return 'With caption';
      case _GalleryFilter.edited:
        return 'Edited';
      case _GalleryFilter.favorites:
        return 'Favorites';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final secondaryTextColor = isDark
        ? scheme.onSurfaceVariant
        : scheme.secondary;
    final visible = _photos.where(_matches).toList();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenMargin,
            vertical: AppSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Gallery',
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: scheme.onSurface,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${visible.length} photos',
                style: AppTypography.bodyMd(color: secondaryTextColor),
              ),
              const SizedBox(height: AppSpacing.md),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final filter in _GalleryFilter.values) ...[
                      ChoiceChip(
                        label: Text(_filterLabel(filter)),
                        selected: _filter == filter,
                        selectedColor: AppColors.primaryCoral,
                        labelStyle: AppTypography.labelSm(
                          color: _filter == filter
                              ? AppColors.onPrimary
                              : scheme.onSurface,
                        ),
                        onSelected: (_) => setState(() => _filter = filter),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: visible.isEmpty
                    ? Center(
                        child: Text(
                          'No photos here yet.',
                          style: AppTypography.bodyMd(
                            color: secondaryTextColor,
                          ),
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: AppSpacing.sm,
                              mainAxisSpacing: AppSpacing.sm,
                            ),
                        itemCount: visible.length,
                        itemBuilder: (context, index) =>
                            _PhotoTile(photo: visible[index]),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PhotoTile extends StatelessWidget {
  final _GalleryPhoto photo;

  const _PhotoTile({required this.photo});

  @override
  Widget build(BuildContext context) {
    final tint = AppColors.primaryCoral.withValues(
      alpha: 0.15 + (photo.id % 4) * 0.12,
    );

    return ClipRRect(
      borderRadius: AppSpacing.roundedSm,
      child: Container(
        color: tint,
        child: Stack(
          children: [
            Center(
              child: Icon(
                Icons.image_outlined,
                size: AppSpacing.guideIconMd,
                color: AppColors.primaryCoral.withValues(alpha: 0.6),
              ),
            ),
            if (photo.edited)
              const Positioned(
                top: AppSpacing.xs,
                left: AppSpacing.xs,
                child: _Badge(icon: Icons.auto_fix_high_rounded),
              ),
            if (photo.favorite)
              const Positioned(
                top: AppSpacing.xs,
                right: AppSpacing.xs,
                child: _Badge(icon: Icons.favorite_rounded),
              ),
            if (photo.hasCaption)
              const Positioned(
                bottom: AppSpacing.xs,
                left: AppSpacing.xs,
                child: _Badge(icon: Icons.notes_rounded),
              ),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final IconData icon;

  const _Badge({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.lightSurface.withValues(alpha: 0.9),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 14, color: AppColors.primaryCoral),
    );
  }
}
