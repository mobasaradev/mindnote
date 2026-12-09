import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/core/error/failure.dart';
import 'package:mindnote/design_system/widgets/async_value_view.dart';

import '../helpers/pump_app.dart';

Widget _view(AsyncValue<List<int>> value, {VoidCallback? onRetry}) =>
    AsyncValueView<List<int>>(
      value: value,
      isEmpty: (d) => d.isEmpty,
      emptyMessage: 'empty',
      onRetry: onRetry,
      builder: (d) => Text('count ${d.length}'),
    );

void main() {
  testWidgets('shows loading', (tester) async {
    await tester.pumpApp(_view(const AsyncValue.loading()));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows empty', (tester) async {
    await tester.pumpApp(_view(const AsyncValue.data([])));
    expect(find.text('empty'), findsOneWidget);
  });

  testWidgets('shows data', (tester) async {
    await tester.pumpApp(_view(const AsyncValue.data([1, 2])));
    expect(find.text('count 2'), findsOneWidget);
  });

  testWidgets('shows failure message and retries', (tester) async {
    var retried = false;
    await tester.pumpApp(
      _view(
        AsyncValue.error(const NetworkFailure(), StackTrace.empty),
        onRetry: () => retried = true,
      ),
    );
    expect(find.text(const NetworkFailure().message), findsOneWidget);
    await tester.tap(find.text('Try again'));
    expect(retried, isTrue);
  });
}
