import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../widgets/share_preview_sheet.dart';
import '../widgets/widgets.dart';

/// Write Caption Screen (MIM-18)
/// Matches the Stitch "Write caption" layout: platform and tone, hint, caption, hashtags, share options.
class WriteCaptionScreen extends StatefulWidget {
  const WriteCaptionScreen({super.key});

  @override
  State<WriteCaptionScreen> createState() => _WriteCaptionScreenState();
}

class _WriteCaptionScreenState extends State<WriteCaptionScreen> {
  static const List<String> _platforms = [
    'Instagram',
    'TikTok',
    'LinkedIn',
    'Facebook',
  ];
  static const List<String> _tones = [
    'Casual',
    'Professional',
    'Funny',
    'Aesthetic',
  ];
  static const List<String> _captions = [
    'Chasing the last bit of golden hour light before the city slows down.',
    'Golden hour, quiet streets, and one more frame before dark.',
    'Last light of the day, caught mid-stride.',
  ];
  static const List<String> _hashtags = [
    '#GoldenHour',
    '#35mmVibes',
    '#CityStrolls',
    '#WeekendMood',
  ];
  static const List<({IconData icon, String label, String name})>
  _shareOptions = [
    (icon: Icons.camera_alt_outlined, label: 'Insta', name: 'Instagram'),
    (icon: Icons.music_note_rounded, label: 'TikTok', name: 'TikTok'),
    (icon: Icons.work_outline_rounded, label: 'LinkedIn', name: 'LinkedIn'),
    (icon: Icons.public_rounded, label: 'FB', name: 'Facebook'),
    (icon: Icons.chat_bubble_outline_rounded, label: 'Chat', name: 'Chat'),
    (icon: Icons.more_horiz_rounded, label: 'More', name: 'Other apps'),
  ];

  final _hintController = TextEditingController(
    text:
        'Chasing the last bit of golden hour light before the city slows down.',
  );
  final _captionController = TextEditingController();
  final _captionFocus = FocusNode();
  String _platform = 'Instagram';
  String _tone = 'Casual';
  int _captionIndex = 0;
  bool _includeCaption = true;
  bool _includeHashtags = true;
  String? _sharePlatform;

  @override
  void initState() {
    super.initState();
    _captionController.text = _captions[0];
  }

  @override
  void dispose() {
    _hintController.dispose();
    _captionController.dispose();
    _captionFocus.dispose();
    super.dispose();
  }

  void _regenerate() {
    setState(() {
      _captionIndex = (_captionIndex + 1) % _captions.length;
      _captionController.text = _captions[_captionIndex];
    });
  }

  void _copy() {
    final parts = [
      if (_includeCaption) _captionController.text,
      if (_includeHashtags) _hashtags.join(' '),
    ];
    Clipboard.setData(ClipboardData(text: parts.join('\n\n')));
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Caption copied')));
  }

  void _saveToGallery() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Saved to gallery')));
  }

  Future<void> _openSharePreview(
    IconData icon,
    String label,
    String name,
  ) async {
    setState(() => _sharePlatform = label);
    final opened = await showSharePreviewSheet(
      context,
      icon: icon,
      platform: name,
      caption: _includeCaption ? _captionController.text : null,
      hashtags: _includeHashtags ? _hashtags : const [],
    );
    if (opened == true && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Ready to share on $name')));
    }
  }

  Widget _sectionLabel(String label, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Text(label, style: AppTypography.labelMd(color: color)),
    );
  }

  Widget _choiceChips({
    required List<String> options,
    required String selected,
    required ValueChanged<String> onChanged,
    required ColorScheme scheme,
  }) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final option in options)
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: ChoiceChip(
                label: Text(option),
                selected: selected == option,
                selectedColor: AppColors.primaryCoral,
                labelStyle: AppTypography.labelSm(
                  color: selected == option
                      ? AppColors.onPrimary
                      : scheme.onSurface,
                ),
                onSelected: (_) => onChanged(option),
              ),
            ),
        ],
      ),
    );
  }

  Widget _shareRow(ColorScheme scheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final option in _shareOptions)
          InkWell(
            onTap: () =>
                _openSharePreview(option.icon, option.label, option.name),
            borderRadius: AppSpacing.roundedPill,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: AppSpacing.guideShareIconSize,
                  height: AppSpacing.guideShareIconSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _sharePlatform == option.label
                        ? AppColors.primaryCoral
                        : scheme.surfaceContainerLow,
                    border: Border.all(color: scheme.outlineVariant),
                  ),
                  child: Icon(
                    option.icon,
                    size: AppSpacing.guideIconMd,
                    color: _sharePlatform == option.label
                        ? AppColors.onPrimary
                        : scheme.onSurface,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  option.label,
                  style: AppTypography.labelMd(color: scheme.onSurface),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _shareSwitch({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
    required Color textColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: AppTypography.bodyMd(color: textColor)),
          ),
          Switch(
            value: value,
            activeTrackColor: AppColors.primaryCoral,
            activeThumbColor: AppColors.onPrimary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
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
          'Write caption',
          style: AppTypography.titleMd(color: scheme.onSurface),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _sectionLabel('PLATFORM', scheme.onSurface),
              _choiceChips(
                options: _platforms,
                selected: _platform,
                onChanged: (value) => setState(() => _platform = value),
                scheme: scheme,
              ),
              const SizedBox(height: AppSpacing.lg),
              _sectionLabel('TONE', scheme.onSurface),
              _choiceChips(
                options: _tones,
                selected: _tone,
                onChanged: (value) => setState(() => _tone = value),
                scheme: scheme,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                controller: _hintController,
                labelText: 'Add a hint (optional)',
                hintText: 'e.g. golden hour, city walk',
                textInputAction: TextInputAction.done,
                prefixIcon: Icon(
                  Icons.edit_outlined,
                  size: AppSpacing.guideIconMd,
                  color: secondaryTextColor,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '13 of 20 left',
                  style: AppTypography.labelSm(color: secondaryTextColor),
                ),
              ),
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
                    TextField(
                      controller: _captionController,
                      focusNode: _captionFocus,
                      maxLines: null,
                      style: AppTypography.bodyMd(color: scheme.onSurface),
                      decoration: const InputDecoration.collapsed(
                        hintText: null,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      children: [
                        for (final tag in _hashtags)
                          Text(
                            tag,
                            style: AppTypography.labelSm(
                              color: AppColors.primaryCoral,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.xs,
                      children: [
                        TextButton.icon(
                          onPressed: () => _captionFocus.requestFocus(),
                          icon: const Icon(Icons.edit_outlined, size: 18),
                          label: const Text('Edit'),
                        ),
                        TextButton.icon(
                          onPressed: _regenerate,
                          icon: const Icon(Icons.refresh_rounded, size: 18),
                          label: const Text('Regenerate'),
                        ),
                        TextButton.icon(
                          onPressed: _copy,
                          icon: const Icon(Icons.copy_rounded, size: 18),
                          label: const Text('Copy'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              _sectionLabel('SHARE TO', scheme.onSurface),
              _shareRow(scheme),
              const SizedBox(height: AppSpacing.lg),
              _shareSwitch(
                label: 'Include caption',
                value: _includeCaption,
                onChanged: (value) => setState(() => _includeCaption = value),
                textColor: scheme.onSurface,
              ),
              _shareSwitch(
                label: 'Include hashtags',
                value: _includeHashtags,
                onChanged: (value) => setState(() => _includeHashtags = value),
                textColor: scheme.onSurface,
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                text: 'Save to gallery',
                height: AppSpacing.minTouchTarget,
                backgroundColor: AppColors.primaryCoral,
                textColor: AppColors.onPrimary,
                onPressed: _saveToGallery,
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
