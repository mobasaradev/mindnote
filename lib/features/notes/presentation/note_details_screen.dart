import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/app/widgets/main_bottom_bar.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_tag.dart';
import 'package:mindnote/core/widgets/assistant_fab.dart';
import 'package:mindnote/core/widgets/async_value_view.dart';
import 'package:mindnote/features/notes/presentation/controllers/note_detail_controller.dart';
import 'package:mindnote/features/notes/presentation/widgets/ai_summary_card.dart';
import 'package:mindnote/features/notes/presentation/widgets/category_sheet.dart';
import 'package:mindnote/features/notes/presentation/widgets/manage_tags_sheet.dart';
import 'package:mindnote/features/notes/presentation/widgets/note_details_header.dart';
import 'package:mindnote/features/notes/presentation/widgets/note_details_top_bar.dart';
import 'package:mindnote/features/notes/presentation/widgets/note_label_chip.dart';
import 'package:mindnote/features/notes/presentation/widgets/note_meta_section.dart';
import 'package:mindnote/features/notes/presentation/widgets/note_player_card.dart';
import 'package:mindnote/features/notes/presentation/widgets/note_tasks_section.dart';
import 'package:mindnote/features/notes/presentation/widgets/transcript_preview_card.dart';

/// One note: recording, AI summary, tasks, transcript preview, category and
/// tags. Sharing, playback and adding tasks are not built yet.
class NoteDetailsScreen extends ConsumerWidget {
  const NoteDetailsScreen({required this.noteId, super.key});

  final String noteId;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    body: SafeArea(
      bottom: false,
      child: Column(
        children: [
          NoteDetailsTopBar(
            onBack: () =>
                context.canPop() ? context.pop() : context.go(AppRoutes.notes),
          ),
          Expanded(
            child: AsyncValueView(
              value: ref.watch(noteDetailControllerProvider(noteId)),
              onRetry: () =>
                  ref.invalidate(noteDetailControllerProvider(noteId)),
              builder: (note) => ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  AppSpacing.s12,
                  AppSpacing.screenPadding,
                  AppSpacing.s48 + AppSpacing.s24,
                ),
                children: [
                  NoteDetailsHeader(note: note),
                  const SizedBox(height: AppSpacing.s24),
                  NotePlayerCard(note: note),
                  const SizedBox(height: AppSpacing.s24),
                  AiSummaryCard(points: note.summary),
                  const SizedBox(height: AppSpacing.s24),
                  NoteTasksSection(
                    tasks: note.tasks,
                    onToggle: ref
                        .read(noteDetailControllerProvider(noteId).notifier)
                        .toggleTask,
                  ),
                  const SizedBox(height: AppSpacing.s24),
                  TranscriptPreviewCard(
                    note: note,
                    onRead: () =>
                        context.push(AppRoutes.noteTranscriptFor(noteId)),
                  ),
                  const SizedBox(height: AppSpacing.s24),
                  NoteMetaSection(
                    title: 'CATEGORY',
                    editLabel: 'Edit category',
                    onEdit: () => showCategorySheet(context, noteId: noteId),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: NoteLabelChip(
                        label: note.category.label.toUpperCase(),
                        color: AppColors.brand50,
                        background: AppColors.brand50.withValues(alpha: 0.1),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s24),
                  NoteMetaSection(
                    title: 'TAGS',
                    editLabel: 'Edit tags',
                    onEdit: () => showManageTagsSheet(context, noteId: noteId),
                    child: Wrap(
                      spacing: AppSpacing.s10,
                      runSpacing: AppSpacing.s10,
                      children: [
                        for (final tag in note.tags)
                          AppTag(
                            label: tag,
                            color: AppColors.neutral50,
                            backgroundColor: AppColors.neutral10,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
    bottomNavigationBar: const MainBottomBar(selectedIndex: MainTab.notes),
    floatingActionButton: const AssistantFab(),
    floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
  );
}
