import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'screens/app_shell.dart';
import 'screens/create_account_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/sign_in_screen.dart';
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
  bool _signedIn = false;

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

  void _handleSignedIn() {
    if (!mounted) return;
    setState(() {
      _signedIn = true;
    });
  }

  Widget _currentScreen() {
    if (_showSplash) {
      return SplashScreen(
        key: const ValueKey('splash'),
        onCompleted: _completeSplash,
      );
    }
    if (_signedIn) {
      return AppShell(
        key: const ValueKey('app_shell'),
        currentThemeMode: _themeMode,
        onThemeModeChanged: _updateThemeMode,
      );
    }
    return _AuthGate(key: const ValueKey('auth'), onSignedIn: _handleSignedIn);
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
        child: _currentScreen(),
      ),
    );
  }
}

class _AuthGate extends StatelessWidget {
  final VoidCallback onSignedIn;

  const _AuthGate({super.key, required this.onSignedIn});

  @override
  Widget build(BuildContext context) {
    return SignInScreen(
      onSignIn: (email, password) {
        final isValid = email.isNotEmpty && password.isNotEmpty;
        if (isValid) {
          onSignedIn();
        }
        return isValid;
      },
      onGoogleSignIn: onSignedIn,
      onForgotPasswordTap: () {
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => ForgotPasswordScreen()));
      },
      onCreateAccountTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (routeContext) => CreateAccountScreen(
              onCreateAccount: (name, email, password) {
                final isValid =
                    name.isNotEmpty && email.isNotEmpty && password.isNotEmpty;
                if (!isValid) return;
                Navigator.of(routeContext).popUntil((route) => route.isFirst);
                onSignedIn();
              },
              onGoogleSignIn: () {
                Navigator.of(routeContext).popUntil((route) => route.isFirst);
                onSignedIn();
              },
              onSignInTap: () => Navigator.of(routeContext).pop(),
            ),
          ),
        );
      },
    );
  }
}
