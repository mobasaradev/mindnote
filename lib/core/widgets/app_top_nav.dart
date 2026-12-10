import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';

/// 48px top bar with a leading back arrow (kit "Top Nav").
class AppTopNav extends StatelessWidget {
  const AppTopNav({required this.onBack, super.key});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    child: Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: InkResponse(
          onTap: onBack,
          radius: 24,
          child: SvgPicture.asset(
            AppAssets.arrowLeft,
            width: 24,
            height: 24,
            semanticsLabel: 'Back',
          ),
        ),
      ),
    ),
  );
}
