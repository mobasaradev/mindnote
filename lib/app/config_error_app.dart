import 'package:flutter/material.dart';
import 'package:mindnote/design_system/theme/app_theme.dart';
import 'package:mindnote/design_system/widgets/app_error_view.dart';

/// Shown instead of the app when required build configuration is missing.
/// Lists setting names only, never values.
class ConfigErrorApp extends StatelessWidget {
  const ConfigErrorApp({required this.missingKeys, super.key});

  final List<String> missingKeys;

  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    home: Scaffold(
      body: SafeArea(
        child: AppErrorView(
          message:
              'Missing configuration: ${missingKeys.join(', ')}.\n'
              'Run with --dart-define-from-file=env/dev.json '
              '(see env/dev.example.json).',
        ),
      ),
    ),
  );
}
