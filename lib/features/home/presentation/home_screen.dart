import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/widgets/app_empty_view.dart';

/// Placeholder until the notes feature is built.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('MindNote')),
    body: const AppEmptyView(message: 'Your notes will appear here.'),
  );
}
