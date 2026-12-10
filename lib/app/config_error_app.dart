import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_theme.dart';
import 'package:mindnote/core/widgets/app_error_view.dart';

/// Shown instead of the app when required build configuration is missing.
/// Lists setting names only, never values.
class ConfigErrorApp extends StatelessWidget {
  const ConfigErrorApp({required this.missingKeys, super.key});

  final List<String> missingKeys;

  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: AppTheme.light,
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
