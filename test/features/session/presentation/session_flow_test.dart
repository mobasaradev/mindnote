import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/pump_router_app.dart';

/// Login -> email -> Sign In -> Home -> Meetings tab.
Future<void> _openSession(WidgetTester tester) async {
  await pumpRouterApp(tester, completed: true);
  await tester.pumpAndSettle();
  await tester.tap(find.text('Continue with Email'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Sign In'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Meetings'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('the Meetings tab opens the live recording screen', (
    tester,
  ) async {
    await _openSession(tester);

    expect(find.text('RECORDING'), findsOneWidget);
    expect(find.text('00:14:23'), findsOneWidget);
    expect(find.bySemanticsLabel('Pause recording'), findsOneWidget);
  });

  testWidgets('pause opens the dialog; Resume closes it', (tester) async {
    await _openSession(tester);

    await tester.tap(find.bySemanticsLabel('Pause recording'));
    await tester.pumpAndSettle();
    expect(find.text('Recording Paused'), findsOneWidget);
    expect(
      find.text('Would you like to continue or end the session?'),
      findsOneWidget,
    );

    await tester.tap(find.text('Resume'));
    await tester.pumpAndSettle();

    expect(find.text('Recording Paused'), findsNothing);
    expect(find.text('RECORDING'), findsOneWidget);
  });

  testWidgets('End Session moves on to processing', (tester) async {
    await _openSession(tester);
    await tester.tap(find.bySemanticsLabel('Pause recording'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('End Session'));
    await tester.pumpAndSettle();

    expect(find.text('Processing your session...'), findsOneWidget);
    expect(find.text('Organizing action items...'), findsOneWidget);
    expect(find.text('ANALYZING AUDIO'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);
    expect(
      find.text('Recorded at 10:42 AM • 45 mins duration'),
      findsOneWidget,
    );
  });

  testWidgets('back from processing returns to home', (tester) async {
    await _openSession(tester);
    await tester.tap(find.bySemanticsLabel('Pause recording'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('End Session'));
    await tester.pumpAndSettle();

    final navigator = tester.state<NavigatorState>(
      find.byType(Navigator).first,
    );
    navigator.pop();
    await tester.pumpAndSettle();

    expect(find.text('Good Morning, Brian'), findsOneWidget);
  });

  testWidgets('dismissing the dialog keeps recording', (tester) async {
    await _openSession(tester);
    await tester.tap(find.bySemanticsLabel('Pause recording'));
    await tester.pumpAndSettle();

    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(find.text('Recording Paused'), findsNothing);
    expect(find.text('RECORDING'), findsOneWidget);
  });
}
