import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snappose_ai/core/constants/app_constants.dart';
import 'package:snappose_ai/screens/sign_in_screen.dart';
import 'package:snappose_ai/widgets/widgets.dart';

Future<void> _pumpSignIn(
  WidgetTester tester, {
  required bool Function(String, String) onSignIn,
}) {
  return tester.pumpWidget(MaterialApp(home: SignInScreen(onSignIn: onSignIn)));
}

Finder _signInButton() {
  return find.widgetWithText(PrimaryButton, AppConstants.signInButtonLabel);
}

Future<void> _fillForm(WidgetTester tester) async {
  await tester.enterText(find.byType(TextField).at(0), 'memoona@example.com');
  await tester.enterText(find.byType(TextField).at(1), 'secret123');
}

Future<void> _tapSignIn(WidgetTester tester) async {
  await tester.ensureVisible(_signInButton());
  await tester.tap(_signInButton());
  await tester.pump();
}

void main() {
  testWidgets('shows email and password fields and the sign in button', (
    tester,
  ) async {
    await _pumpSignIn(tester, onSignIn: (_, _) => true);

    expect(find.byType(TextField), findsNWidgets(2));
    expect(_signInButton(), findsOneWidget);
  });

  testWidgets('passes trimmed email and password to onSignIn', (tester) async {
    String? sentEmail;
    String? sentPassword;

    await _pumpSignIn(
      tester,
      onSignIn: (email, password) {
        sentEmail = email;
        sentPassword = password;
        return true;
      },
    );

    await tester.enterText(
      find.byType(TextField).at(0),
      '  memoona@example.com ',
    );
    await tester.enterText(find.byType(TextField).at(1), 'secret123');
    await _tapSignIn(tester);

    expect(sentEmail, 'memoona@example.com');
    expect(sentPassword, 'secret123');
  });

  testWidgets('locks sign in after 4 failed attempts', (tester) async {
    await _pumpSignIn(tester, onSignIn: (_, _) => false);
    await _fillForm(tester);

    for (var i = 0; i < 4; i++) {
      await _tapSignIn(tester);
    }

    expect(find.textContaining('Too many attempts'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('successful sign in does not lock the screen', (tester) async {
    var calls = 0;

    await _pumpSignIn(
      tester,
      onSignIn: (_, _) {
        calls++;
        return true;
      },
    );
    await _fillForm(tester);

    for (var i = 0; i < 5; i++) {
      await _tapSignIn(tester);
    }

    expect(calls, 5);
    expect(find.textContaining('Too many attempts'), findsNothing);
  });
}
