import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import 'change_password_screen.dart';
import 'edit_email_screen.dart';

const String _profileEmail = 'memoona@example.com';

enum _ThemeChoice { system, light, dark }

_ThemeChoice _choiceFromMode(ThemeMode? mode) {
  switch (mode) {
    case ThemeMode.system:
      return _ThemeChoice.system;
    case ThemeMode.dark:
      return _ThemeChoice.dark;
    case ThemeMode.light:
    case null:
      return _ThemeChoice.light;
  }
}

ThemeMode _modeFromChoice(_ThemeChoice choice) {
  switch (choice) {
    case _ThemeChoice.system:
      return ThemeMode.system;
    case _ThemeChoice.dark:
      return ThemeMode.dark;
    case _ThemeChoice.light:
      return ThemeMode.light;
  }
}

void _openScreen(BuildContext context, Widget screen) {
  Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
}

/// Profile Screen (MIM-20)
/// Stitch "16 Profile": account rows, theme mode, preferences, privacy, log out.
class ProfileScreen extends StatefulWidget {
  final ThemeMode? currentThemeMode;
  final ValueChanged<ThemeMode>? onThemeModeChanged;

  const ProfileScreen({
    super.key,
    this.currentThemeMode,
    this.onThemeModeChanged,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late _ThemeChoice _themeChoice;
  bool _notificationsOn = true;

  @override
  void initState() {
    super.initState();
    _themeChoice = _choiceFromMode(widget.currentThemeMode);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenMargin,
            vertical: AppSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Profile',
                style: textTheme.headlineMedium?.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              _ProfileHeaderCard(),
              const SizedBox(height: AppSpacing.lg),
              const _SectionTitle(label: 'ACCOUNT'),
              _SettingsCard(
                children: [
                  _SettingsRow(
                    icon: Icons.mail_outline_rounded,
                    label: 'Email address',
                    onTap: () => _openScreen(
                      context,
                      const EditEmailScreen(currentEmail: _profileEmail),
                    ),
                  ),
                  _SettingsRow(
                    icon: Icons.lock_reset_rounded,
                    label: 'Change password',
                    onTap: () =>
                        _openScreen(context, const ChangePasswordScreen()),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              const _SectionTitle(label: 'APPEARANCE'),
              _SettingsCard(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Theme Mode',
                          style: AppTypography.bodyMd(
                            color: AppColors.lightTextPrimary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        SizedBox(
                          width: double.infinity,
                          child: SegmentedButton<_ThemeChoice>(
                            segments: const [
                              ButtonSegment(
                                value: _ThemeChoice.system,
                                label: Text('System'),
                                icon: Icon(Icons.devices_outlined),
                              ),
                              ButtonSegment(
                                value: _ThemeChoice.light,
                                label: Text('Light'),
                                icon: Icon(Icons.light_mode_outlined),
                              ),
                              ButtonSegment(
                                value: _ThemeChoice.dark,
                                label: Text('Dark'),
                                icon: Icon(Icons.dark_mode_outlined),
                              ),
                            ],
                            selected: {_themeChoice},
                            onSelectionChanged: (selection) {
                              setState(() {
                                _themeChoice = selection.first;
                              });
                              widget.onThemeModeChanged?.call(
                                _modeFromChoice(_themeChoice),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              const _SectionTitle(label: 'PREFERENCES'),
              _SettingsCard(
                children: [
                  _SettingsRow(
                    icon: Icons.share_outlined,
                    label: 'Default platform',
                    value: 'Instagram',
                    onTap: () {},
                  ),
                  _SettingsRow(
                    icon: Icons.mic_none_rounded,
                    label: 'Default tone',
                    value: 'Casual',
                    onTap: () {},
                  ),
                  _SettingsRow(
                    icon: Icons.notifications_none_rounded,
                    label: 'Notifications',
                    subtitle: 'Director cues & pose updates',
                    trailing: Switch(
                      value: _notificationsOn,
                      activeTrackColor: AppColors.primaryCoral,
                      activeThumbColor: AppColors.onPrimary,
                      onChanged: (value) {
                        setState(() {
                          _notificationsOn = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              const _SectionTitle(label: 'PRIVACY AND DATA'),
              _SettingsCard(
                children: [
                  _SettingsRow(
                    icon: Icons.shield_outlined,
                    label: 'Privacy notice',
                    onTap: () {},
                  ),
                  _SettingsRow(
                    icon: Icons.delete_outline_rounded,
                    label: 'Delete account and data',
                    labelColor: Theme.of(context).colorScheme.error,
                    iconColor: Theme.of(context).colorScheme.error,
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text('Logged out')));
                  },
                  icon: const Icon(Icons.logout_rounded),
                  label: Text(
                    'Log out',
                    style: AppTypography.bodyMd(color: AppColors.onPrimary),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primaryCoral,
                    foregroundColor: AppColors.onPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppSpacing.roundedPill,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileHeaderCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.lightSurface,
        borderRadius: AppSpacing.roundedCard,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: AppColors.primaryCoral.withValues(alpha: 0.2),
            child: Text(
              'MB',
              style: AppTypography.labelMd(color: AppColors.primaryCoral),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Memoona Bibi',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: AppColors.lightTextPrimary),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  _profileEmail,
                  style: AppTypography.bodyMd(
                    color: AppColors.lightTextPrimary.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String label;

  const _SectionTitle({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Text(
        label,
        style: AppTypography.labelMd(color: AppColors.lightTextPrimary),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;

  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      items.add(children[i]);
      if (i < children.length - 1) {
        items.add(const Divider(height: 1, color: AppColors.lightDivider));
      }
    }
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.lightSurface,
        borderRadius: AppSpacing.roundedCard,
      ),
      child: Column(children: items),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  final String? subtitle;
  final Widget? trailing;
  final Color? labelColor;
  final Color? iconColor;
  final VoidCallback? onTap;

  const _SettingsRow({
    required this.icon,
    required this.label,
    this.value,
    this.subtitle,
    this.trailing,
    this.labelColor,
    this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            Icon(icon, color: iconColor ?? AppColors.lightTextPrimary),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTypography.bodyMd(
                      color: labelColor ?? AppColors.lightTextPrimary,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: AppTypography.labelMd(
                        color: AppColors.lightTextPrimary.withValues(
                          alpha: 0.6,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (value != null)
              Text(
                value!,
                style: AppTypography.bodyMd(
                  color: AppColors.lightTextPrimary.withValues(alpha: 0.6),
                ),
              ),
            if (trailing != null)
              trailing!
            else if (onTap != null)
              Icon(
                Icons.chevron_right_rounded,
                color: AppColors.lightTextPrimary.withValues(alpha: 0.6),
              ),
          ],
        ),
      ),
    );
  }
}
