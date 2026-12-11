import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/search/data/search_repository_provider.dart';

/// Past search phrases, removable one by one or all at once. Removal is not
/// persisted yet.
class RecentSearchesController extends AutoDisposeAsyncNotifier<List<String>> {
  @override
  Future<List<String>> build() async {
    final result = await ref.watch(searchRepositoryProvider).recentSearches();
    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }

  void remove(String phrase) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData([
      for (final item in current)
        if (item != phrase) item,
    ]);
  }

  void clearAll() {
    if (state.value == null) return;
    state = const AsyncData([]);
  }
}

final recentSearchesProvider =
    AsyncNotifierProvider.autoDispose<RecentSearchesController, List<String>>(
      RecentSearchesController.new,
    );
