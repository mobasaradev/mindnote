import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/pump_router_app.dart';

Future<void> _openHome(WidgetTester tester) async {
  await pumpRouterApp(tester, completed: true);
  await tester.pumpAndSettle();
  await tester.tap(find.text('Continue with Email'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Sign In'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Home Notes tab opens Notes; Home tab goes back', (tester) async {
    await _openHome(tester);

    await tester.tap(find.text('Notes'));
    await tester.pumpAndSettle();
    expect(find.text('All Notes'), findsOneWidget);
    expect(find.text('Product Sync'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Good Morning, Brian'), findsOneWidget);
  });

  testWidgets('the search button opens Search', (tester) async {
    await _openHome(tester);
    await tester.tap(find.text('Notes'));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Search'));
    await tester.pumpAndSettle();
    expect(find.text('Recent Searches'), findsOneWidget);
  });

  testWidgets('a recent note on Home opens its details', (tester) async {
    await _openHome(tester);

    await tester.tap(find.text('Q3 Marketing Strategy'));
    await tester.pumpAndSettle();
    expect(find.text('Meeting with Product Team'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Good Morning, Brian'), findsOneWidget);
  });

  testWidgets('list -> details -> transcript -> back to details -> list', (
    tester,
  ) async {
    await _openHome(tester);
    await tester.tap(find.text('Notes'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Q3 Marketing Strategy'));
    await tester.pumpAndSettle();
    expect(find.text('Meeting with Product Team'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Read Full Transcript'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -150));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Read Full Transcript'));
    await tester.pumpAndSettle();
    expect(
      find.text('Meeting Transcript: Q4 Strategy & Product Roadmap'),
      findsOneWidget,
    );

    await tester.tap(find.bySemanticsLabel('Close transcript'));
    await tester.pumpAndSettle();
    // Back on the details screen, still scrolled to the transcript card.
    expect(find.text('Read Full Transcript'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
    expect(find.text('All Notes'), findsOneWidget);
  });

  testWidgets('the Notes tab on a note returns to the list', (tester) async {
    await _openHome(tester);
    await tester.tap(find.text('Notes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Product Sync'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Notes'));
    await tester.pumpAndSettle();
    expect(find.text('All Notes'), findsOneWidget);
  });
}
