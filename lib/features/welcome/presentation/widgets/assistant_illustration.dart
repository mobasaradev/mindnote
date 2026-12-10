import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/widgets/app_list_item.dart';

/// Welcome page 4: the assistant orb with three suggested prompts.
class AssistantIllustration extends StatelessWidget {
  const AssistantIllustration({super.key});

  static const double _tilt = 4 * math.pi / 180;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Image.asset(AppAssets.assistantOrb, width: 88, height: 88),
      const SizedBox(height: 30),
      Transform.rotate(
        angle: -_tilt,
        child: const AppListItem(
          iconAsset: AppAssets.taskList,
          title: 'What are my high-priority tasks?',
        ),
      ),
      const SizedBox(height: 28),
      const AppListItem(
        iconAsset: AppAssets.mail,
        title: 'Draft a follow-up email',
      ),
      const SizedBox(height: 28),
      Transform.rotate(
        angle: _tilt,
        child: const AppListItem(
          iconAsset: AppAssets.note,
          title: 'Summarize my last meeting',
        ),
      ),
    ],
  );
}
