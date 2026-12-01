import 'package:flutter/material.dart';

import 'camera_permission_screen.dart';
import 'camera_screen.dart';
import 'gallery_screen.dart';
import 'profile_screen.dart';

class AppShell extends StatefulWidget {
  final ThemeMode currentThemeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  const AppShell({
    super.key,
    required this.currentThemeMode,
    required this.onThemeModeChanged,
  });

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  static const _cameraIndex = 0;
  static const _galleryIndex = 1;

  int _currentIndex = _cameraIndex;
  bool _cameraAllowed = false;

  void _openGallery() {
    setState(() {
      _currentIndex = _galleryIndex;
    });
  }

  void _allowCamera() {
    setState(() {
      _cameraAllowed = true;
    });
  }

  Widget _cameraTab() {
    if (_cameraAllowed) {
      return CameraScreen(onGalleryTap: _openGallery);
    }
    return CameraPermissionScreen(
      onAllow: _allowCamera,
      onNotNow: _openGallery,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _cameraTab(),
          const GalleryScreen(),
          ProfileScreen(
            currentThemeMode: widget.currentThemeMode,
            onThemeModeChanged: widget.onThemeModeChanged,
          ),
        ],
      ),
      bottomNavigationBar: _currentIndex == _cameraIndex
          ? null
          : BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.camera_alt_outlined),
                  label: 'Camera',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.photo_library_outlined),
                  label: 'Gallery',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  label: 'Profile',
                ),
              ],
            ),
    );
  }
}
