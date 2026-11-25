import 'package:flutter/material.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'screens/app_shell.dart';
import 'screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SnapPoseApp());
}

class SnapPoseApp extends StatefulWidget {
  const SnapPoseApp({super.key});

  @override
  State<SnapPoseApp> createState() => _SnapPoseAppState();
}

class _SnapPoseAppState extends State<SnapPoseApp> {
  ThemeMode _themeMode = ThemeMode.system;
  bool _showSplash = true;

  void _updateThemeMode(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  void _completeSplash() {
    if (!mounted) return;
    setState(() {
      _showSplash = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      home: AnimatedSwitcher(
        duration: AppConstants.splashTransitionDuration,
        child: _showSplash
            ? SplashScreen(
                key: const ValueKey('splash'),
                onCompleted: _completeSplash,
              )
            : AppShell(
                key: const ValueKey('app_shell'),
                currentThemeMode: _themeMode,
                onThemeModeChanged: _updateThemeMode,
              ),
      ),
    );
  }
}
