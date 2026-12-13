import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/app/widgets/main_bottom_bar.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/assistant_fab.dart';
import 'package:mindnote/core/widgets/async_value_view.dart';
import 'package:mindnote/features/notes/presentation/controllers/note_filter_controller.dart';
import 'package:mindnote/features/notes/presentation/controllers/notes_controller.dart';
import 'package:mindnote/features/notes/presentation/controllers/visible_notes_controller.dart';
import 'package:mindnote/features/notes/presentation/widgets/note_filter_bar.dart';
import 'package:mindnote/features/notes/presentation/widgets/notes_list_view.dart';
import 'package:mindnote/features/notes/presentation/widgets/notes_top_bar.dart';

/// The Notes tab: category filter pills and the list of notes. Opening a note
/// is not built yet, so cards are inert.
class NotesScreen extends ConsumerWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    body: SafeArea(
      bottom: false,
      child: Column(
        children: [
          NotesTopBar(onSearch: () => context.push(AppRoutes.search)),
          const SizedBox(height: AppSpacing.s24),
          NoteFilterBar(
            selected: ref.watch(noteFilterControllerProvider),
            onSelected: ref.read(noteFilterControllerProvider.notifier).select,
          ),
          Expanded(
            child: AsyncValueView(
              value: ref.watch(visibleNotesProvider),
              isEmpty: (notes) => notes.isEmpty,
              emptyMessage: 'No notes in this category yet.',
              onRetry: () => ref.invalidate(notesControllerProvider),
              builder: (notes) => NotesListView(notes: notes),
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
