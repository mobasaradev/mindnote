import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';

/// Dark floating pill with the reader's settings and search buttons.
class ReaderToolbar extends StatelessWidget {
  const ReaderToolbar({
    required this.onSettings,
    required this.onSearch,
    super.key,
  });

  final VoidCallback onSettings;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.neutral80,
      borderRadius: BorderRadius.circular(AppRadius.pill),
      boxShadow: const [
        BoxShadow(
          color: Color(0x57000000),
          offset: Offset(0, 3),
          blurRadius: 6,
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkResponse(
            onTap: onSettings,
            radius: 22,
            child: SvgPicture.asset(
              AppAssets.readerSettings,
              width: 22,
              height: 22,
              semanticsLabel: 'Reader settings',
            ),
          ),
          const SizedBox(width: 16),
          InkResponse(
            onTap: onSearch,
            radius: 22,
            child: SvgPicture.asset(
              AppAssets.readerSearch,
              width: 22,
              height: 22,
              semanticsLabel: 'Search transcript',
            ),
          ),
        ],
      ),
    ),
  );
}
