import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/features/search/presentation/controllers/search_filters_controller.dart';
import 'package:mindnote/features/search/presentation/controllers/search_query_controller.dart';
import 'package:mindnote/features/search/presentation/widgets/search_filter_sheet.dart';
import 'package:mindnote/features/search/presentation/widgets/search_results_view.dart';
import 'package:mindnote/features/search/presentation/widgets/search_suggestions.dart';
import 'package:mindnote/features/search/presentation/widgets/search_top_bar.dart';

/// Search: suggestions until something is typed, then results. Filters open
/// in a bottom sheet.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _selectRecent(String phrase) {
    _controller.value = TextEditingValue(
      text: phrase,
      selection: TextSelection.collapsed(offset: phrase.length),
    );
    ref.read(searchQueryProvider.notifier).set(phrase);
  }

  @override
  Widget build(BuildContext context) {
    // Applied filters are auto-disposed; keep them for as long as search is
    // open, even while no results are on screen to watch them.
    ref.listen(searchFiltersProvider, (_, _) {});
    final hasQuery = ref.watch(searchQueryProvider).trim().isNotEmpty;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SearchTopBar(
              controller: _controller,
              onBack: context.pop,
              onChanged: ref.read(searchQueryProvider.notifier).set,
              onFilter: () => showSearchFilterSheet(context),
            ),
            Expanded(
              child: hasQuery
                  ? const SearchResultsView()
                  : SearchSuggestions(onSelectSearch: _selectRecent),
            ),
          ],
        ),
      ),
    );
  }
}
