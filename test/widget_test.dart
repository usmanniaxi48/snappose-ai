import 'package:flutter_test/flutter_test.dart';
import 'package:snappose_ai/main.dart';

void main() {
  testWidgets('SnapPoseApp smoke test and navigation verification', (WidgetTester tester) async {
    await tester.pumpWidget(const SnapPoseApp());
    await tester.pumpAndSettle();

    // Verify navigation tabs exist
    expect(find.text('Camera'), findsWidgets);
    expect(find.text('Gallery'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    // Switch to Profile tab
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Account Credentials'), findsOneWidget);
  });
}
