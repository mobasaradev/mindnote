import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_router.dart';
import 'package:mindnote/core/theme/app_theme.dart';

class MindNoteApp extends ConsumerWidget {
  const MindNoteApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
    title: 'Mind Note',
    theme: AppTheme.light,
    routerConfig: ref.watch(goRouterProvider),
    // The theme is light, so status bar icons must be dark.
    builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: child!,
    ),
  );
}
