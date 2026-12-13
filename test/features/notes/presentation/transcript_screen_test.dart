import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';
import 'package:mindnote/features/notes/presentation/transcript_screen.dart';

import '../../../helpers/pump_screen.dart';

Future<void> _open(WidgetTester tester) => pumpScreen(
  tester,
  const TranscriptScreen(noteId: 'n1'),
  extraRoutes: {'/notes/n1': 'details route'},
);

Color? _background(WidgetTester tester) =>
    tester.widget<Scaffold>(find.byType(Scaffold)).backgroundColor;

double? _bodySize(WidgetTester tester) => tester
    .widget<Text>(find.textContaining('Good morning everyone'))
    .style!
    .fontSize;

Future<void> _openSheet(WidgetTester tester, String label) async {
  await tester.tap(find.bySemanticsLabel(label));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows the title, speakers, timestamps and text', (tester) async {
    await _open(tester);

    expect(
      find.text('Meeting Transcript: Q4 Strategy & Product Roadmap'),
      findsOneWidget,
    );
    expect(find.text('Sarah Miller'), findsWidgets);
    expect(find.text('Speaker 2'), findsOneWidget);
    expect(find.text('• 00:05'), findsOneWidget);
    expect(find.text('• 01:25'), findsOneWidget);
    expect(find.textContaining('Good morning everyone'), findsOneWidget);
    expect(find.bySemanticsLabel('Reader settings'), findsOneWidget);
    expect(find.bySemanticsLabel('Search transcript'), findsOneWidget);
  });

  testWidgets('starts with the light theme at the default text size', (
    tester,
  ) async {
    await _open(tester);

    expect(_background(tester), AppColors.screenBackground);
    expect(_bodySize(tester), 16);
  });

  testWidgets('the close button returns to the note', (tester) async {
    await _open(tester);

    await tester.tap(find.bySemanticsLabel('Close transcript'));
    await tester.pumpAndSettle();
    expect(find.text('details route'), findsOneWidget);
  });

  testWidgets('renaming a speaker updates every line of theirs', (
    tester,
  ) async {
    await _open(tester);

    await tester.tap(find.bySemanticsLabel('Rename Speaker 2'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'David');
    await tester.tap(find.bySemanticsLabel('Save name'));
    await tester.pumpAndSettle();

    expect(find.text('David'), findsOneWidget);
    expect(find.text('Speaker 2'), findsNothing);
    expect(find.byType(TextField), findsNothing);
  });

  testWidgets('submitting the keyboard also saves the name', (tester) async {
    await _open(tester);

    await tester.tap(find.bySemanticsLabel('Rename Speaker 2'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Dana');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(find.text('Dana'), findsOneWidget);
  });

  testWidgets('a blank name keeps the old one', (tester) async {
    await _open(tester);

    await tester.tap(find.bySemanticsLabel('Rename Speaker 2'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '   ');
    await tester.tap(find.bySemanticsLabel('Save name'));
    await tester.pumpAndSettle();

    expect(find.text('Speaker 2'), findsOneWidget);
  });

  group('settings sheet', () {
    testWidgets('Confirm applies the theme and text size', (tester) async {
      await _open(tester);
      await _openSheet(tester, 'Reader settings');

      expect(find.text('FONT SIZE'), findsOneWidget);
      expect(find.text('THEME'), findsOneWidget);

      await tester.tap(find.text('Sepia'));
      await tester.drag(find.byType(Slider), const Offset(400, 0));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Confirm'));
      await tester.pumpAndSettle();

      expect(_background(tester), AppColors.sepiaPaper);
      expect(_bodySize(tester), 20);
    });

    testWidgets('going back without Confirm discards the changes', (
      tester,
    ) async {
      await _open(tester);
      await _openSheet(tester, 'Reader settings');

      await tester.tap(find.text('Sepia'));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Back'));
      await tester.pumpAndSettle();

      expect(_background(tester), AppColors.screenBackground);
    });

    testWidgets('reopening shows the applied choices', (tester) async {
      await _open(tester);
      await _openSheet(tester, 'Reader settings');
      await tester.tap(find.text('Sepia'));
      await tester.tap(find.text('Confirm'));
      await tester.pumpAndSettle();

      await _openSheet(tester, 'Reader settings');
      final sepia = find.bySemanticsLabel('Sepia');
      expect(
        tester.getSemantics(sepia),
        matchesSemantics(
          label: 'Sepia',
          isButton: true,
          isSelected: true,
          hasSelectedState: true,
          hasTapAction: true,
          hasFocusAction: true,
          isFocusable: true,
        ),
      );
    });
  });

  group('search sheet', () {
    bool highlighted(WidgetTester tester) {
      final spans = <TextSpan>[];
      for (final text in tester.widgetList<Text>(find.byType(Text))) {
        final span = text.textSpan;
        if (span is TextSpan) {
          spans.addAll(span.children!.whereType<TextSpan>());
        }
      }
      return spans.any(
        (s) =>
            s.style?.backgroundColor == AppColors.brand20 &&
            s.text == 'latency',
      );
    }

    testWidgets('Search highlights matches, ignoring case', (tester) async {
      await _open(tester);
      await _openSheet(tester, 'Search transcript');

      expect(find.text('Search text...'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'LATENCY');
      await tester.tap(find.widgetWithText(AppPrimaryButton, 'Search'));
      await tester.pumpAndSettle();

      expect(highlighted(tester), isTrue);
    });

    testWidgets('searching for nothing clears the highlight', (tester) async {
      await _open(tester);
      await _openSheet(tester, 'Search transcript');
      await tester.enterText(find.byType(TextField), 'latency');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(highlighted(tester), isTrue);

      await _openSheet(tester, 'Search transcript');
      expect(find.text('latency'), findsOneWidget); // prefilled
      await tester.enterText(find.byType(TextField), '  ');
      await tester.tap(find.widgetWithText(AppPrimaryButton, 'Search'));
      await tester.pumpAndSettle();

      expect(highlighted(tester), isFalse);
    });
  });
}
