import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';
import 'package:mindnote/core/widgets/section_heading.dart';
import 'package:mindnote/features/notes/domain/note_category.dart';
import 'package:mindnote/features/search/domain/search_filters.dart';
import 'package:mindnote/features/search/presentation/controllers/search_filters_controller.dart';
import 'package:mindnote/features/search/presentation/widgets/filter_radio_row.dart';
import 'package:mindnote/features/search/presentation/widgets/filter_toggle.dart';

/// Opens the filter sheet over the current screen.
Future<void> showSearchFilterSheet(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.white,
      barrierColor: AppColors.scrim,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.sheet),
        ),
      ),
      builder: (_) => const SearchFilterSheet(),
    );

/// Date, category and duration choices. Edits a draft; Apply saves it.
class SearchFilterSheet extends ConsumerStatefulWidget {
  const SearchFilterSheet({super.key});

  @override
  ConsumerState<SearchFilterSheet> createState() => _SearchFilterSheetState();
}

class _SearchFilterSheetState extends ConsumerState<SearchFilterSheet> {
  late SearchFilters _draft = ref.read(searchFiltersProvider);

  void _apply() {
    ref.read(searchFiltersProvider.notifier).apply(_draft);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 12),
              width: 64,
              height: 5,
              decoration: BoxDecoration(
                color: AppColors.neutral10,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
            ),
          ),
          SizedBox(
            height: 48,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: InkResponse(
                        onTap: context.pop,
                        radius: 24,
                        child: SvgPicture.asset(
                          AppAssets.arrowLeft,
                          width: 24,
                          height: 24,
                          semanticsLabel: 'Close filters',
                        ),
                      ),
                    ),
                  ),
                  Text(
                    'Filter',
                    style: textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                        onTap: () =>
                            setState(() => _draft = SearchFilters.none),
                        child: Text(
                          'Reset all',
                          style: textTheme.labelLarge!.copyWith(
                            color: AppColors.brand50,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenPadding,
              AppSpacing.s16,
              AppSpacing.screenPadding,
              AppSpacing.s24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SectionHeading(title: 'DATE', muted: true),
                const SizedBox(height: AppSpacing.s12),
                Wrap(
                  spacing: AppSpacing.s12,
                  runSpacing: AppSpacing.s12,
                  children: [
                    for (final filter in DateFilter.values)
                      FilterToggle(
                        label: filter.label,
                        selected: _draft.date == filter,
                        onTap: () => setState(
                          () => _draft = _draft.withDate(
                            _draft.date == filter ? null : filter,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s24),
                const SectionHeading(title: 'CATEGORY', muted: true),
                const SizedBox(height: AppSpacing.s12),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSpacing.s12,
                  mainAxisSpacing: AppSpacing.s12,
                  mainAxisExtent: 38,
                  children: [
                    for (final category in NoteCategory.values)
                      FilterToggle(
                        label: category.label,
                        showCheckbox: true,
                        selected: _draft.categories.contains(category),
                        onTap: () => setState(
                          () => _draft = _draft.toggleCategory(category),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s24),
                const SectionHeading(title: 'DURATION', muted: true),
                const SizedBox(height: AppSpacing.s12),
                for (final filter in DurationFilter.values)
                  FilterRadioRow(
                    label: filter.label,
                    selected: _draft.duration == filter,
                    onTap: () => setState(
                      () => _draft = _draft.withDuration(
                        _draft.duration == filter ? null : filter,
                      ),
                    ),
                  ),
                const SizedBox(height: AppSpacing.s24),
                AppPrimaryButton(
                  label: 'Apply Filters',
                  leadingAsset: AppAssets.tick,
                  showArrow: false,
                  onPressed: _apply,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
