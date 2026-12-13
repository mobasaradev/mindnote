import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_circle_checkbox.dart';
import 'package:mindnote/features/notes/domain/note_detail.dart';

/// Checkbox and title of one task; done tasks are struck through.
class NoteTaskRow extends StatelessWidget {
  const NoteTaskRow({required this.task, required this.onToggle, super.key});

  final NoteTask task;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      AppCircleCheckbox(checked: task.isDone, onChanged: (_) => onToggle()),
      const SizedBox(width: AppSpacing.s10),
      Expanded(
        child: Text(
          task.title,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            color: task.isDone ? AppColors.neutral30 : AppColors.neutral50,
            decoration: task.isDone ? TextDecoration.lineThrough : null,
          ),
        ),
      ),
    ],
  );
}
