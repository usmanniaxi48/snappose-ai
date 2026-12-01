import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snappose_ai/core/constants/app_constants.dart';
import 'package:snappose_ai/core/theme/app_theme.dart';
import 'package:snappose_ai/screens/guide_screen.dart';

void main() {
  testWidgets(
    'GuideScreen progresses through 4 steps and calls completion callback',
    (WidgetTester tester) async {
      var completedCalls = 0;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: GuideScreen(
            onCompleted: () => completedCalls++,
          ),
        ),
      );

      // Step 1: Pose
      expect(find.text(AppConstants.guideStepLabel(1)), findsOneWidget);
      expect(find.text(AppConstants.guidePoseTitle), findsOneWidget);
      expect(find.text(AppConstants.guidePoseDescription), findsOneWidget);
      expect(find.text(AppConstants.guideSkipLabel), findsOneWidget);
      expect(find.text(AppConstants.guideNextLabel), findsOneWidget);

      // Step 2: Shutter
      await tester.tap(find.text(AppConstants.guideNextLabel));
      await tester.pumpAndSettle();
      expect(find.text(AppConstants.guideStepLabel(2)), findsOneWidget);
      expect(find.text(AppConstants.guideShutterTitle), findsOneWidget);
      expect(find.text(AppConstants.guideShutterDescription), findsOneWidget);
      expect(find.text(AppConstants.guideSkipLabel), findsOneWidget);

      // Step 3: Save
      await tester.tap(find.text(AppConstants.guideNextLabel));
      await tester.pumpAndSettle();
      expect(find.text(AppConstants.guideStepLabel(3)), findsOneWidget);
      expect(find.text(AppConstants.guideSaveTitle), findsOneWidget);
      expect(find.text(AppConstants.guideSaveDescription), findsOneWidget);
      expect(find.text(AppConstants.guideSkipLabel), findsOneWidget);

      // Step 4: Share (Got it replaces Next)
      await tester.tap(find.text(AppConstants.guideNextLabel));
      await tester.pumpAndSettle();
      expect(find.text(AppConstants.guideStepLabel(4)), findsOneWidget);
      expect(find.text(AppConstants.guideShareTitle), findsOneWidget);
      expect(find.text(AppConstants.guideShareDescription), findsOneWidget);
      expect(find.text(AppConstants.guideSkipLabel), findsOneWidget);
      expect(find.text(AppConstants.guideGotItLabel), findsOneWidget);
      expect(find.text(AppConstants.guideNextLabel), findsNothing);

      await tester.tap(find.text(AppConstants.guideGotItLabel));
      await tester.pump();
      expect(completedCalls, 1);
    },
  );

  testWidgets('GuideScreen Skip triggers callback on step 1', (
    WidgetTester tester,
  ) async {
    var skipCalls = 0;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: GuideScreen(
          onCompleted: () => skipCalls++,
        ),
      ),
    );

    await tester.tap(find.text(AppConstants.guideSkipLabel));
    await tester.pump();
    expect(skipCalls, 1);
  });
}
