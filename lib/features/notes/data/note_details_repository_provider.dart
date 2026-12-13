import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/features/notes/data/sample_note_details_repository.dart';
import 'package:mindnote/features/notes/domain/note_details_repository.dart';

final noteDetailsRepositoryProvider = Provider<NoteDetailsRepository>(
  (ref) => const SampleNoteDetailsRepository(),
);
