import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../widgets/widgets.dart';

/// Edit With Prompt Screen (MIM-17)
/// Matches the Stitch "Edit with prompt" layout: before/after preview, prompt field, suggestions.
class EditWithPromptScreen extends StatefulWidget {
  const EditWithPromptScreen({super.key});

  @override
  State<EditWithPromptScreen> createState() => _EditWithPromptScreenState();
}

class _EditWithPromptScreenState extends State<EditWithPromptScreen> {
  static const int _dailyLimit = 5;
  static const List<String> _suggestions = [
    'Sunset background',
    'Soft studio light',
    'Clean white wall',
  ];

  final _promptController = TextEditingController();
  int _editsLeft = 3;
  String? _appliedPrompt;

  @override
  void initState() {
    super.initState();
    _promptController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  bool get _canApply =>
      _promptController.text.trim().isNotEmpty && _editsLeft > 0;

  void _handleApply() {
    setState(() {
      _editsLeft--;
      _appliedPrompt = _promptController.text.trim();
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Edit applied')));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final secondaryTextColor = isDark
        ? scheme.onSurfaceVariant
        : scheme.secondary;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Edit with prompt',
          style: AppTypography.titleMd(color: scheme.onSurface),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'CAFE LUNA',
                style: AppTypography.titleMd(color: scheme.onSurface),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  const Expanded(
                    child: _PreviewTile(label: 'Before', alpha: 0.15),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: _PreviewTile(
                      label: 'After',
                      alpha: 0.3,
                      caption: _appliedPrompt,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                '$_editsLeft of $_dailyLimit edits left today',
                style: AppTypography.labelSm(color: secondaryTextColor),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                controller: _promptController,
                labelText: 'Describe the change',
                hintText: 'e.g. Sunset background',
                textInputAction: TextInputAction.done,
                prefixIcon: Icon(
                  Icons.auto_fix_high_rounded,
                  size: AppSpacing.guideIconMd,
                  color: secondaryTextColor,
                ),
                onSubmitted: (_) {
                  if (_canApply) _handleApply();
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final suggestion in _suggestions)
                    ActionChip(
                      label: Text(suggestion),
                      onPressed: () {
                        _promptController.text = suggestion;
                        _promptController.selection = TextSelection.collapsed(
                          offset: suggestion.length,
                        );
                      },
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                text: 'Apply edit',
                height: AppSpacing.minTouchTarget,
                backgroundColor: AppColors.primaryCoral,
                textColor: AppColors.onPrimary,
                onPressed: _canApply ? _handleApply : null,
              ),
              const SizedBox(height: AppSpacing.sm),
              TextButton(
                onPressed: () => Navigator.maybePop(context),
                child: Text(
                  'Cancel',
                  style: AppTypography.titleMd(color: AppColors.primaryCoral),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PreviewTile extends StatelessWidget {
  final String label;
  final double alpha;
  final String? caption;

  const _PreviewTile({required this.label, required this.alpha, this.caption});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.labelSm(color: scheme.onSurface)),
        const SizedBox(height: AppSpacing.xs),
        AspectRatio(
          aspectRatio: 3 / 4,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.primaryCoral.withValues(alpha: alpha),
              borderRadius: AppSpacing.roundedCard,
            ),
            child: Center(
              child: Icon(
                Icons.image_outlined,
                size: AppSpacing.guideIconMd,
                color: AppColors.primaryCoral.withValues(alpha: 0.6),
              ),
            ),
          ),
        ),
        if (caption != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            caption!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.labelSm(color: scheme.onSurface),
          ),
        ],
      ],
    );
  }
}
