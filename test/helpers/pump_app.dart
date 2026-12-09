import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/design_system/theme/app_theme.dart';

extension PumpApp on WidgetTester {
  /// Pumps [child] inside a ProviderScope and themed MaterialApp.
  Future<void> pumpApp(Widget child, {List<Override> overrides = const []}) =>
      pumpWidget(
        ProviderScope(
          overrides: overrides,
          child: MaterialApp(
            theme: AppTheme.light,
            home: Scaffold(body: child),
          ),
        ),
      );
}
