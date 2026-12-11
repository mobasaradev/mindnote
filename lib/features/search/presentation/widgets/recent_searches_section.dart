import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/section_heading.dart';
import 'package:mindnote/features/search/presentation/controllers/recent_searches_controller.dart';
import 'package:mindnote/features/search/presentation/widgets/recent_search_item.dart';

/// "Recent Searches" with Clear all. Hidden when there is nothing to show.
class RecentSearchesSection extends ConsumerWidget {
  const RecentSearchesSection({required this.onSelect, super.key});

  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final phrases = ref.watch(recentSearchesProvider).value ?? const [];
    if (phrases.isEmpty) return const SizedBox.shrink();
    final controller = ref.read(recentSearchesProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeading(
          title: 'Recent Searches',
          actionLabel: 'Clear all',
          onAction: controller.clearAll,
          muted: true,
        ),
        const SizedBox(height: AppSpacing.s16),
        for (final phrase in phrases)
          RecentSearchItem(
            phrase: phrase,
            onTap: () => onSelect(phrase),
            onRemove: () => controller.remove(phrase),
          ),
      ],
    );
  }
}
