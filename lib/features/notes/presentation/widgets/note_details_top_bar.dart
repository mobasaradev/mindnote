import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';

/// Back arrow with share and more buttons. Share and more are not built yet.
class NoteDetailsTopBar extends StatelessWidget {
  const NoteDetailsTopBar({required this.onBack, super.key});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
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
          const Spacer(),
          // TODO(notes): share and more actions.
          SvgPicture.asset(
            AppAssets.share,
            width: 24,
            height: 24,
            semanticsLabel: 'Share',
          ),
          const SizedBox(width: 12),
          SvgPicture.asset(
            AppAssets.moreVertical,
            width: 22,
            height: 22,
            semanticsLabel: 'More',
          ),
        ],
      ),
    ),
  );
}
