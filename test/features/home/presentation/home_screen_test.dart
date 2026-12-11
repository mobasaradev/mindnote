import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/error/failure.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/core/theme/app_theme.dart';
import 'package:mindnote/features/home/data/home_repository_provider.dart';
import 'package:mindnote/features/home/data/sample_home_repository.dart';
import 'package:mindnote/features/home/domain/home_content.dart';
import 'package:mindnote/features/home/domain/home_repository.dart';
import 'package:mindnote/features/home/presentation/home_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements HomeRepository {}

Future<void> _pump(WidgetTester tester, HomeRepository repository) async {
  tester.view.physicalSize = const Size(1179, 2556);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [homeRepositoryProvider.overrideWithValue(repository)],
      child: MaterialApp(theme: AppTheme.light, home: const HomeScreen()),
    ),
  );
}

void main() {
  testWidgets('success: shows greeting, notes, tasks and categories', (
    tester,
  ) async {
    await _pump(tester, const SampleHomeRepository());
    await tester.pumpAndSettle();

    expect(find.text('Monday , 12 Oct'), findsOneWidget);
    expect(find.text('Good Morning, Brian'), findsOneWidget);
    expect(find.text('Search notes, transcripts, tags...'), findsOneWidget);
    expect(find.text('Recent Notes'), findsOneWidget);
    expect(find.text('Q3 Marketing Strategy'), findsOneWidget);
    expect(find.text('Tasks'), findsNWidgets(2)); // section heading + tab
    expect(find.text('URGENT'), findsOneWidget);
    expect(find.text('MEDIUM'), findsOneWidget);
    expect(find.text('DONE'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Personal'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Category'), findsOneWidget);
    expect(find.text('156 notes'), findsOneWidget);
  });

  testWidgets('bottom bar shows four tabs with Home selected', (tester) async {
    await _pump(tester, const SampleHomeRepository());
    await tester.pumpAndSettle();

    for (final label in ['Home', 'Meetings', 'Notes', 'Tasks']) {
      expect(find.bySemanticsLabel(label), findsWidgets);
    }
    expect(find.bySemanticsLabel('AI assistant'), findsOneWidget);
  });

  testWidgets('ticking a task marks it done', (tester) async {
    await _pump(tester, const SampleHomeRepository());
    await tester.pumpAndSettle();
    expect(find.text('DONE'), findsOneWidget);

    // The first task's checkbox.
    await tester.tap(find.byType(InkResponse).at(1));
    await tester.pumpAndSettle();

    expect(find.text('DONE'), findsNWidgets(2));
    expect(find.text('URGENT'), findsNothing);
  });

  testWidgets('loading: shows a progress indicator', (tester) async {
    final repository = _MockRepository();
    final never = Completer<Result<HomeContent>>();
    when(() => repository.load()).thenAnswer((_) => never.future);

    await _pump(tester, repository);
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('empty: shows the empty message', (tester) async {
    final repository = _MockRepository();
    when(() => repository.load()).thenAnswer(
      (_) async => const Ok(
        HomeContent(
          dateLabel: 'Monday , 12 Oct',
          greeting: 'Good Morning, Brian',
          recentNotes: [],
          tasks: [],
          categories: [],
        ),
      ),
    );

    await _pump(tester, repository);
    await tester.pumpAndSettle();

    expect(find.text('Your notes will appear here.'), findsOneWidget);
  });

  testWidgets('error: shows the failure message and retries', (tester) async {
    final repository = _MockRepository();
    var calls = 0;
    when(() => repository.load()).thenAnswer((_) async {
      calls++;
      return calls == 1
          ? const Err(DatabaseFailure())
          : const Ok(
              HomeContent(
                dateLabel: 'Monday , 12 Oct',
                greeting: 'Good Morning, Brian',
                recentNotes: [],
                tasks: [],
                categories: [],
              ),
            );
    });

    await _pump(tester, repository);
    await tester.pumpAndSettle();
    expect(find.text(const DatabaseFailure().message), findsOneWidget);

    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(find.text(const DatabaseFailure().message), findsNothing);
    expect(calls, 2);
  });
}
