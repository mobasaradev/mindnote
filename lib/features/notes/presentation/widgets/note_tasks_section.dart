import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_shadows.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_card.dart';
import 'package:mindnote/core/widgets/section_heading.dart';
import 'package:mindnote/features/notes/domain/note_detail.dart';
import 'package:mindnote/features/notes/presentation/widgets/note_task_row.dart';

/// "Tasks" heading and the card listing a note's tasks. Adding a task is not
/// built yet.
class NoteTasksSection extends StatelessWidget {
  const NoteTasksSection({
    required this.tasks,
    required this.onToggle,
    super.key,
  });

  final List<NoteTask> tasks;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const SectionHeading(title: 'Tasks', actionLabel: '+ Add New Task'),
      const SizedBox(height: AppSpacing.s12),
      AppCard(
        borderColor: AppColors.neutral10,
        padding: const EdgeInsets.all(21),
        shadows: AppShadows.cardSubtle,
        child: Column(
          children: [
            for (var i = 0; i < tasks.length; i++) ...[
              if (i > 0)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.s16),
                  child: Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.neutral10,
                  ),
                ),
              NoteTaskRow(
                task: tasks[i],
                onToggle: () => onToggle(tasks[i].id),
              ),
            ],
          ],
        ),
      ),
    ],
  );
}
