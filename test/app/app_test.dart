import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/app.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/welcome/data/onboarding_repository.dart';
import 'package:mindnote/features/welcome/presentation/onboarding_controller.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements OnboardingRepository {}

void main() {
  late _MockRepository repository;

  setUp(() {
    repository = _MockRepository();
    when(
      () => repository.markCompleted(),
    ).thenAnswer((_) async => const Ok<void>(null));
  });

  Future<void> pumpApp(
    WidgetTester tester, {
    required bool completed,
    Duration splash = Duration.zero,
  }) async {
    // A phone-sized screen (393x852 logical pixels).
    tester.view.physicalSize = const Size(1179, 2556);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    when(() => repository.isCompleted()).thenAnswer((_) async => Ok(completed));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          onboardingRepositoryProvider.overrideWithValue(repository),
          splashMinDurationProvider.overrideWithValue(splash),
        ],
        child: const MindNoteApp(),
      ),
    );
  }

  testWidgets('shows the splash while the minimum duration runs', (
    tester,
  ) async {
    await pumpApp(tester, completed: false, splash: const Duration(seconds: 1));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Mind Note'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Capture Every Detail'), findsOneWidget);
  });

  testWidgets('first launch shows the welcome flow', (tester) async {
    await pumpApp(tester, completed: false);
    await tester.pumpAndSettle();

    expect(find.text('Capture Every Detail'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('a returning user goes straight to home', (tester) async {
    await pumpApp(tester, completed: true);
    await tester.pumpAndSettle();

    expect(find.text('Your notes will appear here.'), findsOneWidget);
    expect(find.text('Capture Every Detail'), findsNothing);
  });

  testWidgets('Continue walks all four pages, then Get Started finishes', (
    tester,
  ) async {
    await pumpApp(tester, completed: false);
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
    expect(find.text('Your notes will appear here.'), findsOneWidget);
  });

  testWidgets('Skip finishes the flow from the first page', (tester) async {
    await pumpApp(tester, completed: false);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    verify(() => repository.markCompleted()).called(1);
    expect(find.text('Your notes will appear here.'), findsOneWidget);
  });

  testWidgets('swiping changes the page text', (tester) async {
    await pumpApp(tester, completed: false);
    await tester.pumpAndSettle();

    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1000);
    await tester.pumpAndSettle();

    expect(find.text('Instant Insights'), findsOneWidget);
  });
}
