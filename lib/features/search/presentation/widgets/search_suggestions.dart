import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/features/search/presentation/widgets/recent_notes_section.dart';
import 'package:mindnote/features/search/presentation/widgets/recent_searches_section.dart';

/// What search shows before anything is typed.
class SearchSuggestions extends StatelessWidget {
  const SearchSuggestions({required this.onSelectSearch, super.key});

  final ValueChanged<String> onSelectSearch;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(
      AppSpacing.screenPadding,
      AppSpacing.s24,
      AppSpacing.screenPadding,
      AppSpacing.s32 + AppSpacing.s16,
    ),
    children: [
      RecentSearchesSection(onSelect: onSelectSearch),
      const SizedBox(height: AppSpacing.s32),
      const RecentNotesSection(),
    ],
  );
}
