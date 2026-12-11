import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/theme/app_text_styles.dart';
import 'package:mindnote/features/home/domain/task_preview.dart';

/// Corner badge on a task card: DONE, URGENT, MEDIUM or LOW.
class TaskStatusBadge extends StatelessWidget {
  const TaskStatusBadge({required this.task, super.key});

  final TaskPreview task;

  @override
  Widget build(BuildContext context) {
    final (label, background, foreground) = task.isDone
        ? ('DONE', AppColors.success, AppColors.white)
        : switch (task.priority) {
            TaskPriority.urgent => (
              'URGENT',
              AppColors.destructive,
              AppColors.white,
            ),
            TaskPriority.medium => (
              'MEDIUM',
              AppColors.warning,
              AppColors.onWarning,
            ),
            TaskPriority.low => (
              'LOW',
              AppColors.neutral10,
              AppColors.neutral50,
            ),
          };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(4),
          bottomLeft: Radius.circular(4),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s8,
          vertical: AppSpacing.s4,
        ),
        child: Text(
          label,
          style: AppTextStyles.body2xs.copyWith(
            color: foreground,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
