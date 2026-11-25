import 'package:flutter_test/flutter_test.dart';
import 'package:snappose_ai/core/constants/app_constants.dart';
import 'package:snappose_ai/main.dart';

void main() {
  testWidgets(
    'SnapPoseApp shows Splash then navigates to AppShell',
    (WidgetTester tester) async {
      await tester.pumpWidget(const SnapPoseApp());
      await tester.pump();

      // Verify Splash screen content is displayed first
      expect(find.text(AppConstants.brandWordmark), findsOneWidget);
      expect(find.text(AppConstants.brandSuffix), findsOneWidget);
      expect(find.text(AppConstants.appTagline), findsOneWidget);

      // Advance past the splash duration to open AppShell
      await tester.pump(AppConstants.splashDuration);
      await tester.pumpAndSettle();

      // Verify navigation tabs exist
      expect(find.text('Camera'), findsWidgets);
      expect(find.text('Gallery'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);

      // Switch to Profile tab
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      expect(find.text('Account Credentials'), findsOneWidget);
    },
  );
}
