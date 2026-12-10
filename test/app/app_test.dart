import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/pump_router_app.dart';

void main() {
  testWidgets('shows the splash while the minimum duration runs', (
    tester,
  ) async {
    await pumpRouterApp(
      tester,
      completed: false,
      splash: const Duration(seconds: 1),
    );
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Mind Note'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Capture Every Detail'), findsOneWidget);
  });

  testWidgets('first launch shows the welcome flow', (tester) async {
    await pumpRouterApp(tester, completed: false);
    await tester.pumpAndSettle();

    expect(find.text('Capture Every Detail'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('a returning user goes straight to login', (tester) async {
    await pumpRouterApp(tester, completed: true);
    await tester.pumpAndSettle();

    expect(find.text('Continue with Email'), findsOneWidget);
    expect(find.text('Capture Every Detail'), findsNothing);
  });

  testWidgets(
    'Continue walks all four pages, then Get Started lands on login',
    (tester) async {
      final repository = await pumpRouterApp(tester, completed: false);
      await tester.pumpAndSettle();

      for (final title in [
        'Instant Insights',
        'Actionable Tasks',
        'Meet Your AI Assistant',
      ]) {
        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();
        expect(find.text(title), findsOneWidget);
      }

      expect(find.text('Skip'), findsNothing);
      expect(find.text('Get Started'), findsOneWidget);

      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      verify(() => repository.markCompleted()).called(1);
      expect(find.text('Continue with Email'), findsOneWidget);
    },
  );

  testWidgets('Skip finishes the flow from the first page', (tester) async {
    final repository = await pumpRouterApp(tester, completed: false);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    verify(() => repository.markCompleted()).called(1);
    expect(find.text('Continue with Email'), findsOneWidget);
  });

  testWidgets('swiping changes the page text', (tester) async {
    await pumpRouterApp(tester, completed: false);
    await tester.pumpAndSettle();

    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1000);
    await tester.pumpAndSettle();

    expect(find.text('Instant Insights'), findsOneWidget);
  });
}
