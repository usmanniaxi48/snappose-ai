import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snappose_ai/core/constants/app_constants.dart';
import 'package:snappose_ai/main.dart';

void main() {
  testWidgets('SnapPoseApp shows Splash then navigates to AppShell', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SnapPoseApp());
    await tester.pump();

    expect(find.text(AppConstants.brandWordmark), findsOneWidget);
    expect(find.text(AppConstants.brandSuffix), findsOneWidget);
    expect(find.text(AppConstants.appTagline), findsOneWidget);

    await tester.pump(AppConstants.splashDuration);
    await tester.pumpAndSettle();

    // Camera tab opens first and hides the bottom navigation
    expect(find.text('Move slightly left'), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsNothing);

    // Gallery button on the camera opens the Gallery tab with navigation
    await tester.tap(find.byIcon(Icons.photo_library_outlined).first);
    await tester.pumpAndSettle();
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Memoona Bibi'), findsOneWidget);
  });
}
