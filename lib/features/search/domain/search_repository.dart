import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/notes/domain/note_preview.dart';
import 'package:mindnote/features/search/domain/search_filters.dart';
import 'package:mindnote/features/search/domain/search_result.dart';

abstract interface class SearchRepository {
  Future<Result<List<String>>> recentSearches();
  Future<Result<List<NotePreview>>> recentNotes();
  Future<Result<List<SearchResult>>> search(
    String query,
    SearchFilters filters,
  );
}
