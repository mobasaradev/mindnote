import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/core/widgets/async_value_view.dart';
import 'package:mindnote/features/notes/presentation/controllers/note_detail_controller.dart';
import 'package:mindnote/features/notes/presentation/controllers/transcript_reader_controller.dart';
import 'package:mindnote/features/notes/presentation/controllers/transcript_search_controller.dart';
import 'package:mindnote/features/notes/presentation/reader_palette.dart';
import 'package:mindnote/features/notes/presentation/widgets/reader_settings_sheet.dart';
import 'package:mindnote/features/notes/presentation/widgets/reader_toolbar.dart';
import 'package:mindnote/features/notes/presentation/widgets/transcript_header.dart';
import 'package:mindnote/features/notes/presentation/widgets/transcript_part.dart';
import 'package:mindnote/features/notes/presentation/widgets/transcript_search_sheet.dart';

/// Full-screen transcript reader with adjustable text size and theme, text
/// search and speaker renaming.
class TranscriptScreen extends ConsumerWidget {
  const TranscriptScreen({required this.noteId, super.key});

  final String noteId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(transcriptReaderControllerProvider);
    final query = ref.watch(transcriptSearchControllerProvider);
    final palette = settings.theme.palette;
    return Scaffold(
      backgroundColor: palette.contentBackground,
      body: AsyncValueView(
        value: ref.watch(noteDetailControllerProvider(noteId)),
        onRetry: () => ref.invalidate(noteDetailControllerProvider(noteId)),
        builder: (note) => Column(
          children: [
            TranscriptHeader(
              title: note.transcriptTitle,
              palette: palette,
              onClose: () => context.canPop()
                  ? context.pop()
                  : context.go(AppRoutes.noteDetailsFor(noteId)),
            ),
            Expanded(
              child: Stack(
                children: [
                  RawScrollbar(
                    thumbColor: palette.scrollbar,
                    thickness: 8,
                    radius: const Radius.circular(6),
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 120),
                      itemCount: note.segments.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 32),
                      itemBuilder: (context, index) {
                        final segment = note.segments[index];
                        final speaker = note.speakerOf(segment);
                        return TranscriptPart(
                          segment: segment,
                          speaker: speaker,
                          isPrimarySpeaker:
                              note.speakers.first.id == speaker.id,
                          palette: palette,
                          fontSize: settings.bodyFontSize,
                          query: query,
                          onRename: (name) => ref
                              .read(
                                noteDetailControllerProvider(noteId).notifier,
                              )
                              .renameSpeaker(speaker.id, name),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: 89,
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              palette.contentBackground.withValues(alpha: 0),
                              palette.contentBackground,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: MediaQuery.paddingOf(context).bottom + 16,
                    child: Center(
                      child: ReaderToolbar(
                        onSettings: () => showReaderSettingsSheet(context),
                        onSearch: () => showTranscriptSearchSheet(context),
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
