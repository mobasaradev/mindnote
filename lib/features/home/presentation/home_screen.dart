import 'package:flutter/material.dart';
import 'package:mindnote/design_system/widgets/app_empty_view.dart';

/// Placeholder until the notes feature is built.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('MindNote')),
    body: const AppEmptyView(message: 'Your notes will appear here.'),
  );
}
