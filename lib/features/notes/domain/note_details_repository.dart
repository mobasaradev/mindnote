import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/notes/domain/note_detail.dart';

abstract interface class NoteDetailsRepository {
  Future<Result<NoteDetail>> load(String id);
}
