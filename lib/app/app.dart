import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/app/router/app_router.dart';
import 'package:mindnote/design_system/theme/app_theme.dart';

class MindNoteApp extends ConsumerWidget {
  const MindNoteApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
    title: 'MindNote',
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    routerConfig: ref.watch(goRouterProvider),
  );
}
