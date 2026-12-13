import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';

/// 48px bar with the centered "Notes" title and a search button.
class NotesTopBar extends StatelessWidget {
  const NotesTopBar({required this.onSearch, super.key});

  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            'Notes',
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w700),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: InkResponse(
              onTap: onSearch,
              radius: 24,
              child: SvgPicture.asset(
                AppAssets.search,
                width: 24,
                height: 24,
                semanticsLabel: 'Search',
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
