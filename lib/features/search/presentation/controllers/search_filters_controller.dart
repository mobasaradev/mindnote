import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/features/search/domain/search_filters.dart';

/// The applied filters. Reset when search closes.
class SearchFiltersController extends AutoDisposeNotifier<SearchFilters> {
  @override
  SearchFilters build() => SearchFilters.none;

  void apply(SearchFilters filters) => state = filters;
}

final searchFiltersProvider =
    NotifierProvider.autoDispose<SearchFiltersController, SearchFilters>(
      SearchFiltersController.new,
    );
