import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/async_value_view.dart';
import 'package:mindnote/core/widgets/section_heading.dart';
import 'package:mindnote/features/search/domain/search_result.dart';
import 'package:mindnote/features/search/presentation/controllers/search_results_controller.dart';
import 'package:mindnote/features/search/presentation/widgets/search_result_item.dart';

/// Results for the typed query: loading, error, empty or the result card.
class SearchResultsView extends ConsumerWidget {
  const SearchResultsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => AsyncValueView(
    value: ref.watch(searchResultsProvider),
    isEmpty: (results) => results.isEmpty,
    emptyMessage: 'No notes match your search.',
    onRetry: () => ref.invalidate(searchResultsProvider),
    builder: (results) => _ResultsList(results: results),
  );
}

class _ResultsList extends StatelessWidget {
  const _ResultsList({required this.results});

  final List<SearchResult> results;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(
      AppSpacing.screenPadding,
      AppSpacing.s24,
      AppSpacing.screenPadding,
      AppSpacing.s32 + AppSpacing.s16,
    ),
    children: [
      SectionHeading(title: 'Search Result (${results.length})', muted: true),
      const SizedBox(height: AppSpacing.s16),
      DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s16),
          child: Column(
            children: [
              for (var i = 0; i < results.length; i++) ...[
                if (i > 0) ...[
                  const SizedBox(height: AppSpacing.s20),
                  const Divider(),
                  const SizedBox(height: AppSpacing.s20),
                ],
                SearchResultItem(result: results[i]),
              ],
            ],
          ),
        ),
      ),
    ],
  );
}
