import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_theme.dart';

/// Pumps one screen on a 393x852 phone inside a tiny router, so screens that
/// call `context.push/go/pop` work. [extraRoutes] maps a path to the text it
/// shows, to check where a navigation went.
Future<void> pumpScreen(
  WidgetTester tester,
  Widget screen, {
  List<Override> overrides = const [],
  Map<String, String> extraRoutes = const {},
}) async {
  tester.view.physicalSize = const Size(1179, 2556);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => screen),
      for (final entry in extraRoutes.entries)
        GoRoute(
          path: entry.key,
          builder: (context, state) => Scaffold(body: Text(entry.value)),
        ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
}
