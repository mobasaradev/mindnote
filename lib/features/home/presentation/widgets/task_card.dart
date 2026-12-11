import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_circle_checkbox.dart';
import 'package:mindnote/features/home/domain/task_preview.dart';
import 'package:mindnote/features/home/presentation/widgets/task_status_badge.dart';

/// Compact task card: priority badge, checkbox, title and source/due line.
/// Completed tasks are struck through and faded.
class TaskCard extends StatelessWidget {
  const TaskCard({required this.task, required this.onToggle, super.key});

  final TaskPreview task;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TaskStatusBadge(task: task),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.s16,
                AppSpacing.s4,
                AppSpacing.s16,
                AppSpacing.s16,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.s4),
                    child: AppCircleCheckbox(
                      checked: task.isDone,
                      onChanged: (_) => onToggle(),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s12),
                  Expanded(
                    child: Opacity(
                      opacity: task.isDone ? 0.5 : 1,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            task.title,
                            style: textTheme.labelLarge!.copyWith(
                              fontWeight: FontWeight.w500,
                              decoration: task.isDone
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.s8),
                          _TaskInfo(task: task),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TaskInfo extends StatelessWidget {
  const _TaskInfo({required this.task});

  final TaskPreview task;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium!;
    return Wrap(
      spacing: AppSpacing.s8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(AppAssets.taskSource, width: 20, height: 20),
            const SizedBox(width: AppSpacing.s4),
            Text(
              task.noteTitle,
              style: style.copyWith(
                color: task.isDone ? AppColors.neutral30 : AppColors.brand50,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        Text('•', style: style.copyWith(color: AppColors.neutral30)),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(AppAssets.sparklesSolid, width: 20, height: 20),
            const SizedBox(width: AppSpacing.s4),
            Text(
              task.dueLabel,
              style: style.copyWith(
                color: AppColors.destructive,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
