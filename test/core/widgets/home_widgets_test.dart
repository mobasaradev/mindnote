import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/widgets/app_bottom_bar.dart';
import 'package:mindnote/core/widgets/app_circle_checkbox.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';
import 'package:mindnote/core/widgets/app_progress_bar.dart';
import 'package:mindnote/core/widgets/app_tag.dart';
import 'package:mindnote/core/widgets/assistant_fab.dart';
import 'package:mindnote/core/widgets/section_heading.dart';

import '../../helpers/pump_app.dart';

const _items = [
  AppBottomBarItem(label: 'Home', iconAsset: AppAssets.tabHome),
  AppBottomBarItem(label: 'Meetings', iconAsset: AppAssets.tabMeetings),
  AppBottomBarItem(label: 'Notes', iconAsset: AppAssets.tabNotes),
  AppBottomBarItem(label: 'Tasks', iconAsset: AppAssets.taskList),
];

void main() {
  group('SectionHeading', () {
    testWidgets('shows the title and a tappable action', (tester) async {
      var taps = 0;
      await tester.pumpApp(
        SectionHeading(
          title: 'Tasks',
          actionLabel: 'View all',
          onAction: () => taps++,
        ),
      );

      expect(find.text('Tasks'), findsOneWidget);
      await tester.tap(find.text('View all'));
      expect(taps, 1);
    });

    testWidgets('has no action when none is given', (tester) async {
      await tester.pumpApp(const SectionHeading(title: 'Category'));

      expect(find.text('Category'), findsOneWidget);
      expect(find.byType(InkWell), findsNothing);
    });
  });

  group('AppTag', () {
    testWidgets('tints the background from the color by default', (
      tester,
    ) async {
      await tester.pumpApp(
        const AppTag(label: 'Work', color: AppColors.additional3),
      );

      final box = tester.widget<DecoratedBox>(find.byType(DecoratedBox).last);
      final color = (box.decoration as BoxDecoration).color!;
      expect(color.a, closeTo(0.1, 0.01));
      expect(find.text('Work'), findsOneWidget);
    });

    testWidgets('uses an explicit background when given', (tester) async {
      await tester.pumpApp(
        const AppTag(
          label: 'Draft',
          color: AppColors.neutral50,
          backgroundColor: AppColors.neutral10,
        ),
      );

      final box = tester.widget<DecoratedBox>(find.byType(DecoratedBox).last);
      expect((box.decoration as BoxDecoration).color, AppColors.neutral10);
    });
  });

  group('AppCircleCheckbox', () {
    testWidgets('reports the toggled value', (tester) async {
      bool? latest;
      await tester.pumpApp(
        AppCircleCheckbox(checked: false, onChanged: (v) => latest = v),
      );

      await tester.tap(find.byType(AppCircleCheckbox));
      expect(latest, isTrue);
    });

    testWidgets('is inert without a handler', (tester) async {
      await tester.pumpApp(const AppCircleCheckbox(checked: true));

      await tester.tap(find.byType(AppCircleCheckbox));
      expect(tester.takeException(), isNull);
    });
  });

  group('AppBottomBar', () {
    testWidgets('marks the selected tab and reports taps', (tester) async {
      int? tapped;
      await tester.pumpApp(
        AppBottomBar(
          items: _items,
          selectedIndex: 0,
          onSelected: (i) => tapped = i,
        ),
      );

      expect(
        tester
            .getSemantics(find.bySemanticsLabel('Home'))
            .flagsCollection
            .isSelected
            .name,
        'isTrue',
      );
      expect(
        tester
            .getSemantics(find.bySemanticsLabel('Notes'))
            .flagsCollection
            .isSelected
            .name,
        'isFalse',
      );

      await tester.tap(find.text('Notes'));
      expect(tapped, 2); // third entry, after the assistant gap
    });

    testWidgets('tabs are inert without a handler', (tester) async {
      await tester.pumpApp(const AppBottomBar(items: _items, selectedIndex: 0));

      await tester.tap(find.text('Meetings'));
      expect(tester.takeException(), isNull);
    });

    testWidgets('long labels stay on one line', (tester) async {
      await tester.pumpApp(
        const AppBottomBar(
          items: [
            AppBottomBarItem(
              label: 'A very long tab',
              iconAsset: AppAssets.tabHome,
            ),
            AppBottomBarItem(
              label: 'Another long one',
              iconAsset: AppAssets.tabNotes,
            ),
            AppBottomBarItem(
              label: 'And a third long',
              iconAsset: AppAssets.tabNotes,
            ),
            AppBottomBarItem(
              label: 'Fourth long label',
              iconAsset: AppAssets.tabNotes,
            ),
          ],
          selectedIndex: 0,
        ),
      );

      expect(tester.takeException(), isNull);
    });
  });

  group('AssistantFab', () {
    testWidgets('calls its handler', (tester) async {
      var taps = 0;
      await tester.pumpApp(AssistantFab(onPressed: () => taps++));

      await tester.tap(find.bySemanticsLabel('AI assistant'));
      expect(taps, 1);
    });

    testWidgets('is inert without a handler', (tester) async {
      await tester.pumpApp(const AssistantFab());

      await tester.tap(find.bySemanticsLabel('AI assistant'));
      expect(tester.takeException(), isNull);
    });
  });

  group('AppProgressBar', () {
    testWidgets('fills the given fraction of the track', (tester) async {
      await tester.pumpApp(
        const SizedBox(width: 200, child: AppProgressBar(value: 0.5)),
      );

      final fill = tester.widget<FractionallySizedBox>(
        find.byType(FractionallySizedBox),
      );
      expect(fill.widthFactor, 0.5);
      expect(
        tester.getSize(find.byType(FractionallySizedBox)).width,
        closeTo(100, 0.01),
      );
      expect(tester.getSemantics(find.byType(AppProgressBar)).value, '50%');
    });

    testWidgets('rejects values outside 0 to 1', (tester) async {
      expect(() => AppProgressBar(value: 1.5), throwsAssertionError);
      expect(() => AppProgressBar(value: -0.1), throwsAssertionError);
    });
  });

  group('AppPrimaryButton compact', () {
    testWidgets('is shorter than the regular size', (tester) async {
      await tester.pumpApp(
        const Column(
          children: [
            AppPrimaryButton(label: 'Large', onPressed: null, showArrow: false),
            AppPrimaryButton(
              label: 'Small',
              onPressed: null,
              showArrow: false,
              compact: true,
            ),
          ],
        ),
      );

      final large = tester
          .getSize(find.widgetWithText(InkWell, 'Large'))
          .height;
      final small = tester
          .getSize(find.widgetWithText(InkWell, 'Small'))
          .height;
      expect(small, lessThan(large));
      expect(small, closeTo(42, 0.5));
    });
  });
}
