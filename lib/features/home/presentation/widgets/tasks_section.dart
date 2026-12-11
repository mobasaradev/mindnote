import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/section_heading.dart';
import 'package:mindnote/features/home/domain/task_preview.dart';
import 'package:mindnote/features/home/presentation/controllers/home_controller.dart';
import 'package:mindnote/features/home/presentation/widgets/task_card.dart';

/// "Tasks": heading and a list of compact task cards.
class TasksSection extends ConsumerWidget {
  const TasksSection({required this.tasks, super.key});

  final List<TaskPreview> tasks;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeading(title: 'Tasks', actionLabel: 'View all'),
        const SizedBox(height: AppSpacing.s16),
        for (var i = 0; i < tasks.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSpacing.s12),
          TaskCard(
            task: tasks[i],
            onToggle: () => ref
                .read(homeControllerProvider.notifier)
                .toggleTask(tasks[i].id),
          ),
        ],
      ],
    ),
  );
}
