import 'package:flutter/material.dart';

class GalleryPermissionScreen extends StatelessWidget {
  final VoidCallback onAllow;
  final VoidCallback onNotNow;

  const GalleryPermissionScreen({
    super.key,
    required this.onAllow,
    required this.onNotNow,
  });

  static const _coral = Color(0xFFFF6B5B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: _coral.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.photo_library_outlined,
                  size: 44,
                  color: _coral,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'Allow gallery access',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 12),
              Text(
                'SnapPose needs access to your photos so you can browse and pick images from your gallery.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 36),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: _coral),
                  onPressed: onAllow,
                  child: const Text('Allow gallery'),
                ),
              ),
              const SizedBox(height: 8),
              TextButton(onPressed: onNotNow, child: const Text('Not now')),
            ],
          ),
        ),
      ),
    );
  }
}
