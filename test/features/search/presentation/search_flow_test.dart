import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/features/notes/domain/note_category.dart';
import 'package:mindnote/features/search/domain/search_filters.dart';
import 'package:mindnote/features/search/presentation/controllers/search_filters_controller.dart';
import 'package:mindnote/features/search/presentation/widgets/search_filter_sheet.dart';

import '../../../helpers/pump_router_app.dart';

/// Login -> email -> Sign In -> Home -> tap the search field.
Future<void> _openSearch(WidgetTester tester) async {
  await pumpRouterApp(tester, completed: true);
  await tester.pumpAndSettle();
  await tester.tap(find.text('Continue with Email'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Sign In'));
  await tester.pumpAndSettle();
  await tester.tap(find.byType(TextField));
  await tester.pumpAndSettle();
}

Future<void> _type(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  await tester.pumpAndSettle();
}

ProviderContainer _container(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(Scaffold).first));

void main() {
  group('suggestions', () {
    testWidgets('show recent searches and recent notes', (tester) async {
      await _openSearch(tester);

      expect(find.text('Recent Searches'), findsOneWidget);
      expect(find.text('Q3 strategy alignment'), findsOneWidget);
      expect(find.text('biology lecture 4 notes'), findsOneWidget);
      expect(find.text('Recent Notes'), findsOneWidget);
      expect(find.text('Q3 Marketing Strategy'), findsOneWidget);
      expect(find.text('UX Design Lecture'), findsOneWidget);
    });

    testWidgets('a recent search can be removed', (tester) async {
      await _openSearch(tester);

      await tester.tap(find.bySemanticsLabel('Remove Q3 strategy alignment'));
      await tester.pumpAndSettle();

      expect(find.text('Q3 strategy alignment'), findsNothing);
      expect(find.text('biology lecture 4 notes'), findsOneWidget);
    });

    testWidgets('Clear all removes every recent search', (tester) async {
      await _openSearch(tester);

      await tester.tap(find.text('Clear all'));
      await tester.pumpAndSettle();

      expect(find.text('Recent Searches'), findsNothing);
      expect(find.text('Recent Notes'), findsOneWidget);
    });

    testWidgets('tapping a recent search fills the field and searches', (
      tester,
    ) async {
      await _openSearch(tester);

      await tester.tap(find.text('brainstorming session on UX'));
      await tester.pumpAndSettle();

      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        'brainstorming session on UX',
      );
      expect(find.text('Brainstorming: Alpha Features'), findsOneWidget);
      expect(find.text('Recent Searches'), findsNothing);
    });
  });

  group('results', () {
    testWidgets('typing shows matching results with a count', (tester) async {
      await _openSearch(tester);

      await _type(tester, 'project alpha');

      expect(find.text('Search Result (4)'), findsOneWidget);
      expect(find.text('Project Alpha: Initial Briefing'), findsOneWidget);
      expect(find.text('Meeting'), findsOneWidget);
      expect(find.text('Recent Searches'), findsNothing);
    });

    testWidgets('no match shows the empty state', (tester) async {
      await _openSearch(tester);

      await _type(tester, 'zzzz');

      expect(find.text('No notes match your search.'), findsOneWidget);
    });

    testWidgets('clearing the text returns to suggestions', (tester) async {
      await _openSearch(tester);
      await _type(tester, 'alpha');
      expect(find.text('Search Result (4)'), findsOneWidget);

      await _type(tester, '');

      expect(find.text('Recent Searches'), findsOneWidget);
    });
  });

  group('filters', () {
    Finder inSheet(Finder finder) =>
        find.descendant(of: find.byType(SearchFilterSheet), matching: finder);

    testWidgets('the filter button opens the sheet', (tester) async {
      await _openSearch(tester);

      await tester.tap(find.bySemanticsLabel('Filters'));
      await tester.pumpAndSettle();

      expect(find.text('Filter'), findsOneWidget);
      for (final heading in ['DATE', 'CATEGORY', 'DURATION']) {
        expect(find.text(heading), findsOneWidget);
      }
      expect(find.text('Apply Filters'), findsOneWidget);
      expect(find.text('Reset all'), findsOneWidget);
    });

    testWidgets('Apply saves the chosen filters', (tester) async {
      await _openSearch(tester);
      await tester.tap(find.bySemanticsLabel('Filters'));
      await tester.pumpAndSettle();

      await tester.tap(inSheet(find.text('Today')));
      await tester.tap(inSheet(find.text('Work')));
      await tester.tap(inSheet(find.text('Medium (5-20m)')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply Filters'));
      await tester.pumpAndSettle();

      expect(find.byType(SearchFilterSheet), findsNothing);
      expect(
        _container(tester).read(searchFiltersProvider),
        SearchFilters.none
            .withDate(DateFilter.today)
            .toggleCategory(NoteCategory.work)
            .withDuration(DurationFilter.medium),
      );
    });

    testWidgets('closing the sheet without Apply keeps the old filters', (
      tester,
    ) async {
      await _openSearch(tester);
      await tester.tap(find.bySemanticsLabel('Filters'));
      await tester.pumpAndSettle();

      await tester.tap(inSheet(find.text('Today')));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Close filters'));
      await tester.pumpAndSettle();

      expect(
        _container(tester).read(searchFiltersProvider),
        SearchFilters.none,
      );
    });

    testWidgets('Reset all clears the choices; tapping again deselects', (
      tester,
    ) async {
      await _openSearch(tester);
      await tester.tap(find.bySemanticsLabel('Filters'));
      await tester.pumpAndSettle();

      await tester.tap(inSheet(find.text('Today')));
      await tester.tap(inSheet(find.text('Yesterday')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reset all'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply Filters'));
      await tester.pumpAndSettle();
      expect(
        _container(tester).read(searchFiltersProvider),
        SearchFilters.none,
      );

      await tester.tap(find.bySemanticsLabel('Filters'));
      await tester.pumpAndSettle();
      await tester.tap(inSheet(find.text('Today')));
      await tester.tap(inSheet(find.text('Today')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply Filters'));
      await tester.pumpAndSettle();
      expect(_container(tester).read(searchFiltersProvider).date, isNull);
    });

    testWidgets('reopening shows the applied choices', (tester) async {
      await _openSearch(tester);
      await tester.tap(find.bySemanticsLabel('Filters'));
      await tester.pumpAndSettle();
      await tester.tap(inSheet(find.text('Last 7 Days')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply Filters'));
      await tester.pumpAndSettle();

      await tester.tap(find.bySemanticsLabel('Filters'));
      await tester.pumpAndSettle();

      final selected = tester.getSemantics(
        inSheet(find.bySemanticsLabel('Last 7 Days')),
      );
      expect(selected.flagsCollection.isSelected.name, 'isTrue');
    });
  });

  testWidgets('the back arrow returns to home', (tester) async {
    await _openSearch(tester);

    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();

    expect(find.text('Good Morning, Brian'), findsOneWidget);
  });
}
