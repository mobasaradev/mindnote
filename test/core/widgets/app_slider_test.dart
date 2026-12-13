import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_theme.dart';
import 'package:mindnote/core/widgets/app_slider.dart';

Future<void> _pump(WidgetTester tester, Widget slider) => tester.pumpWidget(
  MaterialApp(
    theme: AppTheme.light,
    home: Scaffold(
      body: Center(child: SizedBox(width: 300, child: slider)),
    ),
  ),
);

void main() {
  testWidgets('shows both labels and reports drags', (tester) async {
    double? changed;
    await _pump(
      tester,
      AppSlider(
        value: 0.5,
        startLabel: '15:24',
        endLabel: '-29:36',
        onChanged: (v) => changed = v,
      ),
    );

    expect(find.text('15:24'), findsOneWidget);
    expect(find.text('-29:36'), findsOneWidget);

    await tester.tapAt(tester.getCenter(find.byType(Slider)).translate(100, 0));
    expect(changed, isNotNull);
    expect(changed, greaterThan(0.5));
  });

  testWidgets('without onChanged the slider cannot be moved', (tester) async {
    await _pump(tester, const AppSlider(value: 0.25));
    final slider = tester.widget<Slider>(find.byType(Slider));
    expect(slider.onChanged, isNull);
    expect(slider.value, 0.25);
  });
}
