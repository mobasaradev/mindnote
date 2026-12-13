import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/features/notes/data/sample_notes_repository.dart';
import 'package:mindnote/features/notes/domain/notes_repository.dart';

final notesRepositoryProvider = Provider<NotesRepository>(
  (ref) => const SampleNotesRepository(),
);
