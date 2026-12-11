import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/widgets/app_text_field.dart';

/// Back arrow, search field and filter button.
class SearchTopBar extends StatelessWidget {
  const SearchTopBar({
    required this.controller,
    required this.onBack,
    required this.onChanged,
    required this.onFilter,
    super.key,
  });

  final TextEditingController controller;
  final VoidCallback onBack;
  final ValueChanged<String> onChanged;
  final VoidCallback onFilter;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    child: Row(
      children: [
        InkResponse(
          onTap: onBack,
          radius: 24,
          child: SvgPicture.asset(
            AppAssets.arrowLeft,
            width: 24,
            height: 24,
            semanticsLabel: 'Back',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: AppTextField(
            hint: 'Search...',
            controller: controller,
            autofocus: true,
            textInputAction: TextInputAction.search,
            onChanged: onChanged,
          ),
        ),
        const SizedBox(width: 10),
        InkResponse(
          onTap: onFilter,
          radius: 24,
          child: SvgPicture.asset(
            AppAssets.filter,
            width: 24,
            height: 24,
            semanticsLabel: 'Filters',
          ),
        ),
      ],
    ),
  );
}
