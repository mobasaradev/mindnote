import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/widgets/app_bottom_bar.dart';
import 'package:mindnote/core/widgets/assistant_fab.dart';
import 'package:mindnote/core/widgets/async_value_view.dart';
import 'package:mindnote/features/home/presentation/controllers/home_controller.dart';
import 'package:mindnote/features/home/presentation/widgets/home_content_view.dart';

/// Home: greeting, search entry, recent notes, tasks and categories. The other
/// tabs and the assistant are not built yet, so they are inert.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const _meetingsTab = 1;

  static const _tabs = [
    AppBottomBarItem(label: 'Home', iconAsset: AppAssets.tabHome),
    AppBottomBarItem(label: 'Meetings', iconAsset: AppAssets.tabMeetings),
    AppBottomBarItem(label: 'Notes', iconAsset: AppAssets.tabNotes),
    AppBottomBarItem(label: 'Tasks', iconAsset: AppAssets.taskList),
  ];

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
    bottomNavigationBar: AppBottomBar(
      items: _tabs,
      selectedIndex: 0,
      onSelected: (index) {
        // Meetings starts a recording. The other tabs are not built yet.
        if (index == _meetingsTab) context.push(AppRoutes.sessionLive);
      },
    ),
    floatingActionButton: const AssistantFab(),
    floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
  );
}
