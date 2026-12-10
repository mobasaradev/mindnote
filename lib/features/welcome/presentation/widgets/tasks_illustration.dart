import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_card.dart';
import 'package:mindnote/features/welcome/presentation/widgets/illustration_card_header.dart';
import 'package:mindnote/features/welcome/presentation/widgets/skeleton_task_row.dart';

/// Welcome page 3: a task list with one completed task.
class TasksIllustration extends StatelessWidget {
  const TasksIllustration({super.key});

  static const _divider = SizedBox(
    height: 1,
    width: double.infinity,
    child: ColoredBox(color: AppColors.dividerSubtle),
  );

  @override
  Widget build(BuildContext context) => const AppCard(
    borderColor: AppColors.cardBorderSubtle,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IllustrationCardHeader(title: 'Tasks'),
        SizedBox(height: AppSpacing.s24),
        SkeletonTaskRow(lineWidthFactors: [1, 0.575]),
        SizedBox(height: AppSpacing.s24),
        _divider,
        SizedBox(height: AppSpacing.s24),
        SkeletonTaskRow(
          lineWidthFactors: [1, 0.814],
          checked: true,
          dimmed: true,
        ),
        SizedBox(height: AppSpacing.s24),
        _divider,
        SizedBox(height: AppSpacing.s24),
        SkeletonTaskRow(lineWidthFactors: [1]),
      ],
    ),
  );
}
