import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snappose_ai/core/constants/app_constants.dart';
import 'package:snappose_ai/main.dart';
import 'package:snappose_ai/widgets/widgets.dart';

void main() {
  testWidgets(
    'SnapPoseApp shows Splash, Sign in, camera permission, then the app',
    (WidgetTester tester) async {
      await tester.pumpWidget(const SnapPoseApp());
      await tester.pump();

      expect(find.text(AppConstants.brandWordmark), findsOneWidget);
      expect(find.text(AppConstants.brandSuffix), findsOneWidget);
      expect(find.text(AppConstants.appTagline), findsOneWidget);

      await tester.pump(AppConstants.splashDuration);
      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsNWidgets(2));
      await tester.enterText(
        find.byType(TextField).at(0),
        'memoona@example.com',
      );
      await tester.enterText(find.byType(TextField).at(1), 'secret123');

      final signInButton = find.widgetWithText(
        PrimaryButton,
        AppConstants.signInButtonLabel,
      );
      await tester.ensureVisible(signInButton);
      await tester.tap(signInButton);
      await tester.pumpAndSettle();

      expect(find.text('Allow camera access'), findsOneWidget);

      final allowButton = find.widgetWithText(PrimaryButton, 'Allow camera');
      await tester.ensureVisible(allowButton);
      await tester.tap(allowButton);
      await tester.pumpAndSettle();

      expect(find.text('Move slightly left'), findsOneWidget);
      expect(find.byType(BottomNavigationBar), findsNothing);

      await tester.tap(find.byIcon(Icons.photo_library_outlined).first);
      await tester.pumpAndSettle();
      expect(find.byType(BottomNavigationBar), findsOneWidget);

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      expect(find.text('Memoona Bibi'), findsOneWidget);
    },
  );
}
