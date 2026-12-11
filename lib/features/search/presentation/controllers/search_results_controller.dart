import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/search/data/search_repository_provider.dart';
import 'package:mindnote/features/search/domain/search_result.dart';
import 'package:mindnote/features/search/presentation/controllers/search_filters_controller.dart';
import 'package:mindnote/features/search/presentation/controllers/search_query_controller.dart';

/// Results for the current query and filters; empty while the query is blank.
/// TODO: debounce once search hits real storage.
final searchResultsProvider = FutureProvider.autoDispose<List<SearchResult>>((
  ref,
) async {
  final query = ref.watch(searchQueryProvider).trim();
  final filters = ref.watch(searchFiltersProvider);
  if (query.isEmpty) return const [];
  final result = await ref
      .watch(searchRepositoryProvider)
      .search(query, filters);
  return switch (result) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
});
