import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/search/data/sample_search_repository.dart';
import 'package:mindnote/features/search/domain/search_filters.dart';
import 'package:mindnote/features/search/domain/search_result.dart';

void main() {
  const repository = SampleSearchRepository();

  Future<List<SearchResult>> search(String query) async =>
      ((await repository.search(query, SearchFilters.none))
              as Ok<List<SearchResult>>)
          .value;

  test('matches when any word of the query appears', () async {
    expect(await search('project alpha'), hasLength(4));
    expect(await search('briefing'), hasLength(1));
  });

  test('matching ignores case', () async {
    expect(await search('ALPHA TEAM'), isNotEmpty);
  });

  test('no match gives an empty list', () async {
    expect(await search('zzzz'), isEmpty);
  });

  test('provides recent searches and notes', () async {
    expect(
      ((await repository.recentSearches()) as Ok<List<String>>).value,
      hasLength(3),
    );
    expect(((await repository.recentNotes()) as Ok).value, hasLength(3));
  });
}
