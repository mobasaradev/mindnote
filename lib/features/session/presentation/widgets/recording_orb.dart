import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_shadows.dart';

/// The blue recording visual: two soft rings around a glowing core with an
/// audio wave. Decorative; not animated yet.
class RecordingOrb extends StatelessWidget {
  const RecordingOrb({super.key});

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox.square(
      dimension: 256,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.recordingRing,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: DecoratedBox(
            decoration: const BoxDecoration(
              color: AppColors.recordingRingInner,
              shape: BoxShape.circle,
            ),
            child: SizedBox.square(
              dimension: 224,
              child: Center(
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    gradient: AppColors.recordingCore,
                    shape: BoxShape.circle,
                    boxShadow: AppShadows.recordingOrb,
                  ),
                  child: SizedBox.square(
                    dimension: 192,
                    child: Center(
                      child: SvgPicture.asset(
                        AppAssets.sessionWave,
                        width: 80,
                        height: 80,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
