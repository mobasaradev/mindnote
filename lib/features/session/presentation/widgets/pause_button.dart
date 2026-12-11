import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_shadows.dart';

/// Round red button that pauses the recording.
class PauseButton extends StatelessWidget {
  const PauseButton({required this.onPressed, super.key});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: 'Pause recording',
    child: DecoratedBox(
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.destructiveGradient,
        boxShadow: AppShadows.destructiveButton,
      ),
      child: Material(
        type: MaterialType.transparency,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox.square(
            dimension: 60,
            child: Center(
              child: SvgPicture.asset(AppAssets.pause, width: 32, height: 32),
            ),
          ),
        ),
      ),
    ),
  );
}
