import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The text currently typed in the search field. Reset when search closes.
class SearchQueryController extends AutoDisposeNotifier<String> {
  @override
  String build() => '';

  void set(String query) => state = query;
}

final searchQueryProvider =
    NotifierProvider.autoDispose<SearchQueryController, String>(
      SearchQueryController.new,
    );
