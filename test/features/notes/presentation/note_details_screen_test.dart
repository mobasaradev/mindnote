import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/error/failure.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/core/theme/app_theme.dart';
import 'package:mindnote/core/widgets/app_circle_checkbox.dart';
import 'package:mindnote/features/notes/data/note_details_repository_provider.dart';
import 'package:mindnote/features/notes/domain/note_detail.dart';
import 'package:mindnote/features/notes/domain/note_details_repository.dart';
import 'package:mindnote/features/notes/presentation/note_details_screen.dart';
import 'package:mindnote/features/notes/presentation/widgets/note_task_row.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_screen.dart';

class _MockRepository extends Mock implements NoteDetailsRepository {}

Future<void> _open(WidgetTester tester) => pumpScreen(
  tester,
  const NoteDetailsScreen(noteId: 'n1'),
  extraRoutes: {'/notes/n1/transcript': 'transcript route'},
);

/// Scrolls [finder] into view and a bit further, clear of the bottom bar.
Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  final scrollable = find.byType(Scrollable).first;
  await tester.scrollUntilVisible(finder, 200, scrollable: scrollable);
  await tester.drag(scrollable, const Offset(0, -150));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('success: header, player, summary and tasks', (tester) async {
    await _open(tester);

    expect(find.text('Meeting with Product Team'), findsOneWidget);
    expect(find.text('Oct 24, 2026'), findsOneWidget);
    expect(find.text('45 min'), findsOneWidget);
    expect(find.text('URGENT'), findsOneWidget);
    expect(find.text('Meeting Recording'), findsOneWidget);
    expect(find.text('00:15:24 / 00:45:00'), findsOneWidget);
    expect(find.text('15:24'), findsOneWidget);
    expect(find.text('-29:36'), findsOneWidget);
    expect(find.text('AI Summary'), findsOneWidget);
    expect(find.textContaining('Q4 roadmap'), findsOneWidget);

    await _scrollTo(tester, find.text('+ Add New Task'));
    expect(find.textContaining('Sarah to finalize'), findsOneWidget);
  });

  testWidgets('success: transcript preview, category and tags', (tester) async {
    await _open(tester);

    await _scrollTo(tester, find.text('Read Full Transcript'));
    expect(find.text('Full Transcript'), findsOneWidget);
    expect(find.text('Sarah Miller • 00:05'), findsOneWidget);

    await _scrollTo(tester, find.text('PRODUCT'));
    expect(find.text('WORK'), findsOneWidget);
    expect(find.text('Q4 PLANNING'), findsOneWidget);
  });

  testWidgets('ticking a task strikes it through', (tester) async {
    await _open(tester);
    await _scrollTo(tester, find.textContaining('Update the shared roadmap'));

    bool struck(String title) =>
        tester.widget<Text>(find.textContaining(title)).style!.decoration ==
        TextDecoration.lineThrough;

    const open = 'Update the shared roadmap';
    final checkbox = find.descendant(
      of: find.ancestor(
        of: find.textContaining(open),
        matching: find.byType(NoteTaskRow),
      ),
      matching: find.byType(AppCircleCheckbox),
    );

    expect(struck(open), isFalse);
    expect(struck('James to schedule'), isTrue);

    await tester.tap(checkbox);
    await tester.pumpAndSettle();
    expect(struck(open), isTrue);

    await tester.tap(checkbox);
    await tester.pumpAndSettle();
    expect(struck(open), isFalse);
  });

  testWidgets('Read Full Transcript opens the transcript route', (
    tester,
  ) async {
    await _open(tester);
    await _scrollTo(tester, find.text('Read Full Transcript'));

    await tester.tap(find.text('Read Full Transcript'));
    await tester.pumpAndSettle();
    expect(find.text('transcript route'), findsOneWidget);
  });

  testWidgets('the category sheet saves a new category', (tester) async {
    await _open(tester);
    await _scrollTo(tester, find.bySemanticsLabel('Edit category'));

    await tester.tap(find.bySemanticsLabel('Edit category'));
    await tester.pumpAndSettle();
    expect(find.text('Professional tasks & meetings'), findsOneWidget);
    expect(find.text('Add new category'), findsOneWidget);

    await tester.tap(find.text('Ideas'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('IDEAS'), findsOneWidget);
    expect(find.text('WORK'), findsNothing);
  });

  testWidgets('closing the category sheet without Save keeps the category', (
    tester,
  ) async {
    await _open(tester);
    await _scrollTo(tester, find.bySemanticsLabel('Edit category'));
    await tester.tap(find.bySemanticsLabel('Edit category'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('University'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Back').last);
    await tester.pumpAndSettle();

    expect(find.text('WORK'), findsOneWidget);
  });

  testWidgets('Add new category opens its sheet and Back returns', (
    tester,
  ) async {
    await _open(tester);
    await _scrollTo(tester, find.bySemanticsLabel('Edit category'));
    await tester.tap(find.bySemanticsLabel('Edit category'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add new category'));
    await tester.pumpAndSettle();
    expect(find.text('Category Name'), findsOneWidget);
    expect(find.text('Description (optional)'), findsOneWidget);

    await tester.tap(find.text('Add Category').last);
    await tester.pumpAndSettle();
    expect(find.text('Category Name'), findsNothing);
    expect(find.text('Add new category'), findsOneWidget);
  });

  testWidgets('the tags sheet adds, removes and saves tags', (tester) async {
    await _open(tester);
    await _scrollTo(tester, find.bySemanticsLabel('Edit tags'));
    await tester.tap(find.bySemanticsLabel('Edit tags'));
    await tester.pumpAndSettle();

    expect(find.text('SUGGESTED TAGS'), findsOneWidget);
    // Remove PRODUCT, add FEATURE, then type two more.
    await tester.tap(find.bySemanticsLabel('PRODUCT').last);
    await tester.tap(find.bySemanticsLabel('FEATURE'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'beta, Launch ,');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('PRODUCT'), findsNothing);
    for (final tag in ['Q4 PLANNING', 'FEATURE', 'BETA', 'LAUNCH']) {
      expect(find.text(tag), findsOneWidget);
    }
  });

  testWidgets('a tag typed but not submitted is still saved', (tester) async {
    await _open(tester);
    await _scrollTo(tester, find.bySemanticsLabel('Edit tags'));
    await tester.tap(find.bySemanticsLabel('Edit tags'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'urgent');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    await _scrollTo(tester, find.text('Q4 PLANNING'));
    expect(find.text('URGENT'), findsOneWidget);
  });

  testWidgets('loading: shows a progress indicator', (tester) async {
    final completer = Completer<Result<NoteDetail>>();
    final repository = _MockRepository();
    when(() => repository.load(any())).thenAnswer((_) => completer.future);
    tester.view.physicalSize = const Size(1179, 2556);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          noteDetailsRepositoryProvider.overrideWithValue(repository),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const NoteDetailsScreen(noteId: 'n1'),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    completer.complete(const Err(UnknownFailure()));
    await tester.pumpAndSettle();
  });

  testWidgets('error: shows the message and Try again reloads', (tester) async {
    final repository = _MockRepository();
    when(
      () => repository.load(any()),
    ).thenAnswer((_) async => const Err(UnknownFailure()));
    await pumpScreen(
      tester,
      const NoteDetailsScreen(noteId: 'n1'),
      overrides: [noteDetailsRepositoryProvider.overrideWithValue(repository)],
    );

    expect(find.text(const UnknownFailure().message), findsOneWidget);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    verify(() => repository.load('n1')).called(2);
  });
}
