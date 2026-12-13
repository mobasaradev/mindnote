import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/widgets/main_bottom_bar.dart';
import 'package:mindnote/core/widgets/assistant_fab.dart';
import 'package:mindnote/core/widgets/async_value_view.dart';
import 'package:mindnote/features/home/presentation/controllers/home_controller.dart';
import 'package:mindnote/features/home/presentation/widgets/home_content_view.dart';

/// Home: greeting, search entry, recent notes, tasks and categories. The
/// Tasks tab and the assistant are not built yet, so they are inert.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    body: SafeArea(
      bottom: false,
      child: AsyncValueView(
        value: ref.watch(homeControllerProvider),
        isEmpty: (content) => content.isEmpty,
        emptyMessage: 'Your notes will appear here.',
        onRetry: () => ref.invalidate(homeControllerProvider),
        builder: (content) => HomeContentView(content: content),
      ),
    ),
    bottomNavigationBar: const MainBottomBar(selectedIndex: MainTab.home),
    floatingActionButton: const AssistantFab(),
    floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
  );
}
