import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:snappose_ai/core/constants/app_constants.dart';
import 'package:snappose_ai/core/theme/app_theme.dart';
import 'package:snappose_ai/screens/write_caption_screen.dart';
import 'package:snappose_ai/widgets/share_preview_sheet.dart';

const _allHashtags = '#GoldenHour #35mmVibes #CityStrolls #WeekendMood';

Future<void> _pumpScreen(WidgetTester tester) async {
  // Large view (500 x 1100 logical): the test font is wider than the real one.
  tester.view.physicalSize = const Size(1500, 3300);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(theme: AppTheme.lightTheme, home: const WriteCaptionScreen()),
  );
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('Tapping Insta opens the share preview sheet', (tester) async {
    await _pumpScreen(tester);

    await tester.ensureVisible(find.text('Insta'));
    await tester.tap(find.text('Insta'));
    await tester.pumpAndSettle();

    expect(find.byType(SharePreviewSheet), findsOneWidget);
    expect(
      find.text(AppConstants.sharePreviewTitle('Instagram')),
      findsOneWidget,
    );
    expect(
      find.text(AppConstants.sharePreviewOpenLabel('Instagram')),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byType(SharePreviewSheet),
        matching: find.text(_allHashtags),
      ),
      findsOneWidget,
    );
  });

  testWidgets('Cancel closes the sheet', (tester) async {
    await _pumpScreen(tester);

    await tester.ensureVisible(find.text('Insta'));
    await tester.tap(find.text('Insta'));
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(SharePreviewSheet),
        matching: find.text(AppConstants.sharePreviewCancelLabel),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(SharePreviewSheet), findsNothing);
  });

  testWidgets('Hashtags are hidden when Include hashtags is off', (
    tester,
  ) async {
    await _pumpScreen(tester);

    final hashtagSwitch = find.byType(Switch).last;
    await tester.ensureVisible(hashtagSwitch);
    await tester.tap(hashtagSwitch);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Insta'));
    await tester.tap(find.text('Insta'));
    await tester.pumpAndSettle();

    expect(find.byType(SharePreviewSheet), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(SharePreviewSheet),
        matching: find.text(_allHashtags),
      ),
      findsNothing,
    );
  });
}
