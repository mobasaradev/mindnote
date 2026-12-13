import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/features/notes/domain/reader_settings.dart';

/// Text size and theme of the full transcript.
class TranscriptReaderController extends AutoDisposeNotifier<ReaderSettings> {
  @override
  ReaderSettings build() => const ReaderSettings();

  void apply(ReaderSettings settings) => state = settings;
}

final transcriptReaderControllerProvider =
    AutoDisposeNotifierProvider<TranscriptReaderController, ReaderSettings>(
      TranscriptReaderController.new,
    );
