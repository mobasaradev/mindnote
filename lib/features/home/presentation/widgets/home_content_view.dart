import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_text_field.dart';
import 'package:mindnote/features/home/domain/home_content.dart';
import 'package:mindnote/features/home/presentation/widgets/categories_section.dart';
import 'package:mindnote/features/home/presentation/widgets/home_header.dart';
import 'package:mindnote/features/home/presentation/widgets/recent_notes_section.dart';
import 'package:mindnote/features/home/presentation/widgets/tasks_section.dart';

/// The scrolling body of home once its content has loaded.
class HomeContentView extends StatelessWidget {
  const HomeContentView({required this.content, super.key});

  final HomeContent content;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.only(bottom: AppSpacing.s32 + AppSpacing.s16),
    children: [
      HomeHeader(dateLabel: content.dateLabel, greeting: content.greeting),
      Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenPadding,
          AppSpacing.s16,
          AppSpacing.screenPadding,
          0,
        ),
        child: AppTextField(
          hint: 'Search notes, transcripts, tags...',
          readOnly: true,
          onTap: () => context.push(AppRoutes.search),
        ),
      ),
      const SizedBox(height: AppSpacing.s24),
      if (content.recentNotes.isNotEmpty) ...[
        RecentNotesSection(notes: content.recentNotes),
        const SizedBox(height: 40),
      ],
      if (content.tasks.isNotEmpty) ...[
        TasksSection(tasks: content.tasks),
        const SizedBox(height: 40),
      ],
      if (content.categories.isNotEmpty)
        CategoriesSection(categories: content.categories),
    ],
  );
}
