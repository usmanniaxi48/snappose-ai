import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:snappose_ai/core/constants/app_constants.dart';
import 'package:snappose_ai/screens/create_account_screen.dart';

Widget _wrap(Widget child) => MaterialApp(home: child);

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('CreateAccountScreen', () {
    testWidgets('renders all Stitch Create Account elements', (tester) async {
      await tester.pumpWidget(_wrap(const CreateAccountScreen()));
      await tester.pump();

      // Header
      expect(find.text(AppConstants.createAccountHeadline), findsOneWidget);
      expect(find.text(AppConstants.createAccountSubtitle), findsOneWidget);

      // Pill switcher — "Create account" appears in the switcher tab (1 of 2 total).
      // "Sign in" appears in the switcher tab + footer link (2 total).
      expect(
        find.text(AppConstants.createAccountTabLabel),
        findsNWidgets(2), // switcher tab + primary button
      );
      expect(
        find.text(AppConstants.signInTabLabel),
        findsNWidgets(2), // switcher tab + footer link
      );

      // Form fields (labels)
      expect(find.text(AppConstants.fullNameFieldLabel), findsOneWidget);
      expect(find.text(AppConstants.emailFieldLabel), findsOneWidget);
      expect(find.text(AppConstants.passwordFieldLabel), findsOneWidget);
      expect(find.text(AppConstants.confirmPasswordFieldLabel), findsOneWidget);

      // Google button
      expect(find.text(AppConstants.continueWithGoogleLabel), findsOneWidget);

      // Footer prompt
      expect(find.text(AppConstants.alreadyHaveAccountPrompt), findsOneWidget);

      // Terms texts are inside a RichText — check text contains them
      expect(find.textContaining(AppConstants.termsLinkLabel), findsOneWidget);
      expect(
        find.textContaining(AppConstants.privacyLinkLabel),
        findsOneWidget,
      );
    });

    testWidgets('password show/hide toggle works on password field', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(const CreateAccountScreen()));
      await tester.pump();

      // Password fields start obscured: visibility_off icon
      final visOffIcons = find.byIcon(Icons.visibility_outlined);
      expect(visOffIcons, findsWidgets);

      await tester.tap(visOffIcons.first);
      await tester.pump();

      // After tapping first field's icon, one field shows, one stays hidden
      expect(find.byIcon(Icons.visibility_off_outlined), findsWidgets);
    });

    testWidgets('terms checkbox can be toggled', (tester) async {
      await tester.pumpWidget(_wrap(const CreateAccountScreen()));
      await tester.pump();

      final checkboxFinder = find.byType(Checkbox);
      await tester.ensureVisible(checkboxFinder);
      await tester.pump();

      final checkboxBefore = tester.widget<Checkbox>(checkboxFinder);
      expect(checkboxBefore.value, isFalse);

      await tester.tap(checkboxFinder, warnIfMissed: false);
      await tester.pump();

      final checkboxAfter = tester.widget<Checkbox>(checkboxFinder);
      expect(checkboxAfter.value, isTrue);
    });

    testWidgets('onCreateAccount callback fires on button tap', (tester) async {
      bool called = false;
      await tester.pumpWidget(
        _wrap(
          CreateAccountScreen(
            onCreateAccount: (name, email, password) => called = true,
          ),
        ),
      );
      await tester.pump();

      await tester.enterText(find.byType(TextField).at(0), 'Memoona Bibi');
      await tester.enterText(
        find.byType(TextField).at(1),
        'memoona@example.com',
      );
      await tester.enterText(find.byType(TextField).at(2), 'Secret#123');
      await tester.enterText(find.byType(TextField).at(3), 'Secret#123');

      final checkboxFinder = find.byType(Checkbox);
      await tester.ensureVisible(checkboxFinder);
      await tester.tap(checkboxFinder, warnIfMissed: false);
      await tester.pump();

      final buttonFinder = find
          .text(AppConstants.createAccountButtonLabel)
          .last;
      await tester.ensureVisible(buttonFinder);
      await tester.pump();
      await tester.tap(buttonFinder, warnIfMissed: false);
      await tester.pump();

      expect(called, isTrue);
    });

    testWidgets('onSignInTap callback fires on footer link tap', (
      tester,
    ) async {
      bool called = false;
      await tester.pumpWidget(
        _wrap(CreateAccountScreen(onSignInTap: () => called = true)),
      );
      await tester.pump();

      // "Sign in" appears in switcher (index 0) and footer (index 1).
      // Footer may be off-screen — scroll to it first.
      final footerFinder = find.text(AppConstants.signInLinkLabel).last;
      await tester.ensureVisible(footerFinder);
      await tester.pump();
      await tester.tap(footerFinder, warnIfMissed: false);
      await tester.pump();

      expect(called, isTrue);
    });
  });
}
