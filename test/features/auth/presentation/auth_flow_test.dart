import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/pump_router_app.dart';

Future<void> _openLogin(WidgetTester tester) async {
  await pumpRouterApp(tester, completed: true);
  await tester.pumpAndSettle();
}

Future<void> _tapText(WidgetTester tester, String text) async {
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}

void main() {
  group('login', () {
    testWidgets('shows the logo name and three sign-in options', (
      tester,
    ) async {
      await _openLogin(tester);

      expect(find.text('Mind Note'), findsOneWidget);
      expect(find.text('Continue with Google'), findsOneWidget);
      expect(find.text('Continue with Apple'), findsOneWidget);
      expect(find.text('Continue with Email'), findsOneWidget);
    });

    testWidgets('Google and Apple are inert until auth is built', (
      tester,
    ) async {
      await _openLogin(tester);

      await _tapText(tester, 'Continue with Google');
      await _tapText(tester, 'Continue with Apple');

      expect(find.text('Continue with Email'), findsOneWidget);
    });

    testWidgets('Continue with Email opens the email form', (tester) async {
      await _openLogin(tester);
      await _tapText(tester, 'Continue with Email');

      expect(find.text('Login with email'), findsOneWidget);
    });
  });

  group('login with email', () {
    Future<void> openEmail(WidgetTester tester) async {
      await _openLogin(tester);
      await _tapText(tester, 'Continue with Email');
    }

    testWidgets('shows both fields, the checkbox and the links', (
      tester,
    ) async {
      await openEmail(tester);

      expect(find.text('Email Address'), findsOneWidget);
      expect(find.text('Your email address'), findsOneWidget);
      expect(find.text('Password'), findsNWidgets(2)); // label and hint
      expect(find.text('Keep me signed in'), findsOneWidget);
      expect(find.text('Forgot password'), findsOneWidget);
      expect(find.text('Sign In'), findsOneWidget);
    });

    testWidgets('typed email is shown and the password is masked', (
      tester,
    ) async {
      await openEmail(tester);

      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), 'peter.brian@domain.com');
      await tester.enterText(fields.at(1), 'secret123');
      await tester.pump();

      expect(find.text('peter.brian@domain.com'), findsOneWidget);
      expect(tester.widget<TextField>(fields.at(1)).obscureText, isTrue);
      expect(tester.widget<TextField>(fields.at(0)).obscureText, isFalse);
    });

    testWidgets('Keep me signed in toggles', (tester) async {
      await openEmail(tester);
      final checkbox = find.bySemanticsLabel('Keep me signed in');

      expect(
        tester.getSemantics(checkbox).flagsCollection.isChecked.name,
        'isFalse',
      );
      await tester.tap(find.text('Keep me signed in'));
      await tester.pumpAndSettle();
      expect(
        tester.getSemantics(checkbox).flagsCollection.isChecked.name,
        'isTrue',
      );
    });

    testWidgets('Sign In opens home (stand-in until auth is built)', (
      tester,
    ) async {
      await openEmail(tester);

      await _tapText(tester, 'Sign In');

      expect(find.text('Good Morning, Brian'), findsOneWidget);
      expect(find.text('Login with email'), findsNothing);
    });

    testWidgets('back arrow returns to login', (tester) async {
      await openEmail(tester);

      await tester.tap(find.bySemanticsLabel('Back'));
      await tester.pumpAndSettle();

      expect(find.text('Continue with Google'), findsOneWidget);
    });

    testWidgets('Sign Up link opens sign up', (tester) async {
      await openEmail(tester);
      await _tapText(tester, 'Sign Up');

      expect(find.text('Let’s create your account.'), findsOneWidget);
    });
  });

  group('forgot password', () {
    testWidgets('walks email, code and new password steps', (tester) async {
      await _openLogin(tester);
      await _tapText(tester, 'Continue with Email');
      await _tapText(tester, 'Forgot password');

      expect(find.text('Reset Password'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'peter.brian@domain.com');
      await _tapText(tester, 'Continue');

      expect(find.text('Verify Your Code'), findsOneWidget);
      expect(find.text('Didn’t receive the code? Wait (24s)'), findsOneWidget);
      await _tapText(tester, 'Continue');

      expect(find.text('Create a new password'), findsOneWidget);
      expect(find.text('Confirm password'), findsNWidgets(2));
    });

    testWidgets('Change Password is inert until auth is built', (tester) async {
      await _openLogin(tester);
      await _tapText(tester, 'Continue with Email');
      await _tapText(tester, 'Forgot password');
      await _tapText(tester, 'Continue');
      await _tapText(tester, 'Continue');

      await _tapText(tester, 'Change Password');

      expect(find.text('Create a new password'), findsOneWidget);
    });
  });

  group('verify code', () {
    Future<void> openVerify(WidgetTester tester) async {
      await _openLogin(tester);
      await _tapText(tester, 'Continue with Email');
      await _tapText(tester, 'Forgot password');
      await _tapText(tester, 'Continue');
    }

    testWidgets('typed digits fill the boxes in order', (tester) async {
      await openVerify(tester);

      await tester.enterText(find.byType(TextField), '77');
      await tester.pump();

      expect(find.text('7'), findsNWidgets(2));
    });

    testWidgets('accepts digits only and at most four', (tester) async {
      await openVerify(tester);

      await tester.enterText(find.byType(TextField), '1a2b3456');
      await tester.pump();

      expect(find.text('1'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.text('4'), findsOneWidget);
      expect(find.text('5'), findsNothing);
      expect(find.text('a'), findsNothing);
    });

    testWidgets('focusing the code field brings up a numeric keyboard', (
      tester,
    ) async {
      await openVerify(tester);

      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.keyboardType, TextInputType.number);
      expect(field.autofocus, isTrue);
    });
  });

  group('sign up', () {
    Future<void> openSignUp(WidgetTester tester) async {
      await _openLogin(tester);
      await _tapText(tester, 'Continue with Email');
      await _tapText(tester, 'Sign Up');
    }

    testWidgets('shows the form, the OR divider and social options', (
      tester,
    ) async {
      await openSignUp(tester);

      expect(find.text('Sign Up'), findsNWidgets(2)); // title and button
      expect(find.text('OR'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Continue with Apple'),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Continue with Google'), findsOneWidget);
      expect(find.text('Continue with Apple'), findsOneWidget);
    });

    testWidgets('Sign In link goes to the email login', (tester) async {
      await openSignUp(tester);
      await _tapText(tester, 'Sign In');

      expect(find.text('Login with email'), findsOneWidget);
    });

    testWidgets('Sign Up shows the setting-up screen, then opens home', (
      tester,
    ) async {
      await openSignUp(tester);

      await tester.tap(find.widgetWithText(InkWell, 'Sign Up').first);
      await tester.pumpAndSettle();
      expect(find.text('Setting up your account...'), findsOneWidget);

      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(find.text('Good Morning, Brian'), findsOneWidget);
    });
  });
}
