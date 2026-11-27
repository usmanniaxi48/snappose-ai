import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snappose_ai/core/constants/app_constants.dart';
import 'package:snappose_ai/core/theme/app_theme.dart';
import 'package:snappose_ai/screens/sign_in_screen.dart';

void main() {
  testWidgets('SignInScreen renders Stitch Sign In elements and toggles password', (
    WidgetTester tester,
  ) async {
    String? submittedEmail;
    String? submittedPassword;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: SignInScreen(
          onSignIn: (email, password) {
            submittedEmail = email;
            submittedPassword = password;
          },
        ),
      ),
    );

    expect(find.text(AppConstants.signInWelcomeTitle), findsOneWidget);
    expect(find.text(AppConstants.signInSubtitle), findsOneWidget);
    expect(find.text(AppConstants.signInTabLabel), findsNWidgets(2));
    expect(find.text(AppConstants.createAccountTabLabel), findsNWidgets(2));
    expect(find.text(AppConstants.emailFieldLabel), findsOneWidget);
    expect(find.text(AppConstants.passwordFieldLabel), findsOneWidget);
    expect(find.text(AppConstants.forgotPasswordLabel), findsOneWidget);
    expect(find.text(AppConstants.continueWithGoogleLabel), findsOneWidget);
    expect(find.text(AppConstants.newHerePromptLabel), findsOneWidget);

    // Password starts obscured and toggles on eye icon tap
    final passwordFieldFinder = find.byType(EditableText).last;
    expect(tester.widget<EditableText>(passwordFieldFinder).obscureText, isTrue);

    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();
    expect(tester.widget<EditableText>(passwordFieldFinder).obscureText, isFalse);

    // Enter credentials and submit
    await tester.enterText(find.byType(TextFormField).first, 'user@snappose.ai');
    await tester.enterText(find.byType(TextFormField).last, 'Secret123!');
    await tester.tap(find.widgetWithText(ElevatedButton, AppConstants.signInButtonLabel));
    await tester.pump();

    expect(submittedEmail, 'user@snappose.ai');
    expect(submittedPassword, 'Secret123!');
  });
}
