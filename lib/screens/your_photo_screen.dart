import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import 'edit_with_prompt_screen.dart';
import 'write_caption_screen.dart';

class YourPhotoScreen extends StatefulWidget {
  final VoidCallback? onEditPrompt;
  final VoidCallback? onWriteCaption;

  const YourPhotoScreen({super.key, this.onEditPrompt, this.onWriteCaption});

  @override
  State<YourPhotoScreen> createState() => _YourPhotoScreenState();
}

class _YourPhotoScreenState extends State<YourPhotoScreen> {
  bool _saved = false;

  void _handleSave() {
    setState(() => _saved = true);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Photo saved to gallery')));
  }

  void _openEditPrompt() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const EditWithPromptScreen()));
  }

  void _openWriteCaption() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const WriteCaptionScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Your photo',
          style: AppTypography.titleMd(color: scheme.onSurface),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: 3 / 4,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryCoral.withValues(alpha: 0.15),
                    borderRadius: AppSpacing.roundedCard,
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Icon(
                          Icons.image_outlined,
                          size: 56,
                          color: AppColors.primaryCoral.withValues(alpha: 0.6),
                        ),
                      ),
                      Positioned(
                        left: AppSpacing.md,
                        bottom: AppSpacing.md,
                        child: Text(
                          'CAFE LUNA',
                          style: AppTypography.labelMd(color: scheme.onSurface),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  _ActionButton(
                    icon: _saved ? Icons.check_rounded : Icons.download_rounded,
                    label: _saved ? 'Saved' : 'Save',
                    onTap: _handleSave,
                  ),
                  _ActionButton(
                    icon: Icons.auto_fix_high_rounded,
                    label: 'Edit prompt',
                    onTap: widget.onEditPrompt ?? _openEditPrompt,
                  ),
                  _ActionButton(
                    icon: Icons.edit_note_rounded,
                    label: 'Write caption',
                    onTap: widget.onWriteCaption ?? _openWriteCaption,
                  ),
                  _ActionButton(
                    icon: Icons.delete_outline_rounded,
                    label: 'Discard',
                    color: scheme.error,
                    onTap: () => Navigator.maybePop(context),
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

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppSpacing.roundedCard,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: AppSpacing.minTouchTarget,
                height: AppSpacing.minTouchTarget,
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLow,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color ?? AppColors.primaryCoral),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                label,
                textAlign: TextAlign.center,
                style: AppTypography.labelSm(color: scheme.onSurface),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
