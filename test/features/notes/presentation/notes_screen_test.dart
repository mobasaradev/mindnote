import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/error/failure.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/core/theme/app_theme.dart';
import 'package:mindnote/features/notes/data/notes_repository_provider.dart';
import 'package:mindnote/features/notes/data/sample_notes_repository.dart';
import 'package:mindnote/features/notes/domain/note_preview.dart';
import 'package:mindnote/features/notes/domain/notes_repository.dart';
import 'package:mindnote/features/notes/presentation/notes_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements NotesRepository {}

Future<void> _pump(WidgetTester tester, NotesRepository repository) async {
  tester.view.physicalSize = const Size(1179, 2556);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [notesRepositoryProvider.overrideWithValue(repository)],
      child: MaterialApp(theme: AppTheme.light, home: const NotesScreen()),
    ),
  );
}

void main() {
  testWidgets('success: shows title, filters, notes and tabs', (tester) async {
    await _pump(tester, const SampleNotesRepository());
    await tester.pumpAndSettle();

    expect(find.text('Notes'), findsNWidgets(2)); // title + tab
    for (final label in ['All Notes', 'Work', 'Personal', 'Ideas']) {
      expect(find.text(label), findsWidgets);
    }
    expect(find.text('Q3 Marketing Strategy'), findsOneWidget);
    expect(find.text('2h ago'), findsNWidgets(2));
    expect(find.text('45:20 • Audio'), findsOneWidget);
    expect(find.text('Yesterday'), findsOneWidget);
    expect(find.bySemanticsLabel('Search'), findsOneWidget);
    expect(find.bySemanticsLabel('AI assistant'), findsOneWidget);
  });

  testWidgets('a category pill filters the list; All Notes restores it', (
    tester,
  ) async {
    await _pump(tester, const SampleNotesRepository());
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Work'));
    await tester.pumpAndSettle();
    expect(find.text('Q3 Marketing Strategy'), findsOneWidget);
    expect(find.text('Product Sync'), findsOneWidget);
    expect(find.text('Yesterday'), findsNothing);

    await tester.tap(find.bySemanticsLabel('All Notes'));
    await tester.pumpAndSettle();
    expect(find.text('Yesterday'), findsOneWidget);
  });

  testWidgets('a category without notes shows the empty state', (tester) async {
    await _pump(tester, const SampleNotesRepository());
    await tester.pumpAndSettle();

    // The row scrolls sideways; bring the pill into view first.
    await tester.ensureVisible(find.bySemanticsLabel('Ideas'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Ideas'));
    await tester.pumpAndSettle();
    expect(find.text('No notes in this category yet.'), findsOneWidget);
  });

  testWidgets('a status replaces the category tag', (tester) async {
    await _pump(tester, const SampleNotesRepository());
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Summary Ready'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Summary Ready'), findsOneWidget);
  });

  testWidgets('loading: shows a progress indicator', (tester) async {
    final repository = _MockRepository();
    final completer = Completer<Result<List<NotePreview>>>();
    when(repository.loadAll).thenAnswer((_) => completer.future);
    await _pump(tester, repository);
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    completer.complete(const Ok([]));
    await tester.pumpAndSettle();
  });

  testWidgets('error: shows the message and Try again reloads', (tester) async {
    final repository = _MockRepository();
    when(
      repository.loadAll,
    ).thenAnswer((_) async => const Err(UnknownFailure()));
    await _pump(tester, repository);
    await tester.pumpAndSettle();

    expect(find.text(const UnknownFailure().message), findsOneWidget);

    when(repository.loadAll).thenAnswer((_) async => const Ok(<NotePreview>[]));
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('No notes in this category yet.'), findsOneWidget);
  });
}
