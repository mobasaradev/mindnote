import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/widgets/app_alert.dart';
import 'package:mindnote/core/widgets/app_checkbox_label.dart';
import 'package:mindnote/core/widgets/app_field_frame.dart';
import 'package:mindnote/core/widgets/app_outline_button.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';
import 'package:mindnote/core/widgets/app_text_field.dart';
import 'package:mindnote/features/auth/presentation/verify_code_screen.dart';

import '../../helpers/pump_app.dart';

void main() {
  group('AppTextField', () {
    testWidgets('shows label and hint, and reports typed text', (tester) async {
      String? typed;
      await tester.pumpApp(
        AppTextField(
          label: 'Email Address',
          hint: 'Your email address',
          onChanged: (value) => typed = value,
        ),
      );

      expect(find.text('Email Address'), findsOneWidget);
      expect(find.text('Your email address'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'a@b.co');
      expect(typed, 'a@b.co');
    });

    testWidgets('frame highlights while focused', (tester) async {
      await tester.pumpApp(const AppTextField(label: 'L', hint: 'H'));
      bool focused() =>
          tester.widget<AppFieldFrame>(find.byType(AppFieldFrame)).focused;

      expect(focused(), isFalse);
      await tester.tap(find.byType(TextField));
      await tester.pump();
      expect(focused(), isTrue);
    });

    testWidgets('masks text and uses the small dot style', (tester) async {
      await tester.pumpApp(
        const AppTextField(
          label: 'Password',
          hint: 'Password',
          obscureText: true,
        ),
      );

      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.obscureText, isTrue);
      expect(field.obscuringCharacter, '●');
      expect(field.style!.fontSize, 11);
    });
  });

  group('buttons', () {
    testWidgets('primary button without a handler does nothing', (
      tester,
    ) async {
      await tester.pumpApp(
        const AppPrimaryButton(
          label: 'Sign In',
          onPressed: null,
          showArrow: false,
        ),
      );
      await tester.tap(find.text('Sign In'));
      await tester.pump();
      expect(tester.takeException(), isNull);
    });

    testWidgets('outline button calls its handler', (tester) async {
      var taps = 0;
      await tester.pumpApp(
        AppOutlineButton(label: 'Continue with Email', onPressed: () => taps++),
      );
      await tester.tap(find.text('Continue with Email'));
      expect(taps, 1);
    });
  });

  group('AppCheckboxLabel', () {
    testWidgets('reports the toggled value', (tester) async {
      bool? latest;
      await tester.pumpApp(
        AppCheckboxLabel(
          label: 'Keep me signed in',
          value: false,
          onChanged: (value) => latest = value,
        ),
      );
      await tester.tap(find.text('Keep me signed in'));
      expect(latest, isTrue);
    });
  });

  group('AppAlert', () {
    testWidgets('shows the message and closes', (tester) async {
      var closed = false;
      await tester.pumpApp(
        AppAlert(message: 'Password changed', onClose: () => closed = true),
      );

      expect(find.text('Password changed'), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('Dismiss'));
      expect(closed, isTrue);
    });
  });

  group('VerifyCodeScreen', () {
    testWidgets('shows the incorrect-code message when given one', (
      tester,
    ) async {
      await tester.pumpApp(
        const VerifyCodeScreen(
          errorMessage: 'The code you entered is incorrect.\nPlease try again.',
        ),
      );

      expect(
        find.text('The code you entered is incorrect.\nPlease try again.'),
        findsOneWidget,
      );
    });

    testWidgets('shows no error by default', (tester) async {
      await tester.pumpApp(const VerifyCodeScreen());

      expect(find.textContaining('incorrect'), findsNothing);
    });
  });
}
