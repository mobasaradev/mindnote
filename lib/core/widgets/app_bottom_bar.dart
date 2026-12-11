import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_shadows.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

class AppBottomBarItem {
  const AppBottomBarItem({required this.label, required this.iconAsset});

  final String label;
  final String iconAsset;
}

/// Bottom navigation bar with a free slot in the middle for the assistant
/// button (see `AssistantFab`). [items] must have four entries: two on each
/// side of the gap. Icons are tinted by selection state.
class AppBottomBar extends StatelessWidget {
  const AppBottomBar({
    required this.items,
    required this.selectedIndex,
    this.onSelected,
    super.key,
  });

  final List<AppBottomBarItem> items;
  final int selectedIndex;

  /// Null leaves the tabs inert (screens not built yet).
  final ValueChanged<int>? onSelected;

  @override
  Widget build(BuildContext context) {
    assert(items.length == 4, 'The bar shows two items on each side');
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: AppShadows.bottomBar,
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 66,
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i == 2) const Expanded(child: SizedBox.shrink()),
                Expanded(
                  child: _BottomBarTab(
                    item: items[i],
                    selected: i == selectedIndex,
                    onTap: onSelected == null ? null : () => onSelected!(i),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomBarTab extends StatelessWidget {
  const _BottomBarTab({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final AppBottomBarItem item;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.brand50 : AppColors.neutral40;
    return Semantics(
      selected: selected,
      button: true,
      label: item.label,
      child: InkWell(
        onTap: onTap,
        child: ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s4,
              vertical: 10,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  item.iconAsset,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                ),
                const SizedBox(height: AppSpacing.s6),
                Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
