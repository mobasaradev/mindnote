import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/widgets/app_bottom_bar.dart';

/// Indexes of the main tabs.
abstract final class MainTab {
  static const home = 0;
  static const meetings = 1;
  static const notes = 2;
  static const tasks = 3;
}

/// The app's main tab bar. Home and Notes switch screens, Meetings starts a
/// recording; Tasks is not built yet.
class MainBottomBar extends StatelessWidget {
  const MainBottomBar({required this.selectedIndex, super.key});

  final int selectedIndex;

  static const _tabs = [
    AppBottomBarItem(label: 'Home', iconAsset: AppAssets.tabHome),
    AppBottomBarItem(label: 'Meetings', iconAsset: AppAssets.tabMeetings),
    AppBottomBarItem(label: 'Notes', iconAsset: AppAssets.tabNotes),
    AppBottomBarItem(label: 'Tasks', iconAsset: AppAssets.taskList),
  ];

  @override
  Widget build(BuildContext context) => AppBottomBar(
    items: _tabs,
    selectedIndex: selectedIndex,
    onSelected: (index) {
      switch (index) {
        case MainTab.home:
          context.go(AppRoutes.home);
        case MainTab.meetings:
          context.push(AppRoutes.sessionLive);
        case MainTab.notes:
          context.go(AppRoutes.notes);
      }
    },
  );
}
