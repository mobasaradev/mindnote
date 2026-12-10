import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_card.dart';
import 'package:mindnote/core/widgets/app_chip.dart';

/// Welcome page 1: a recording in progress.
class RecordingIllustration extends StatelessWidget {
  const RecordingIllustration({super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 256,
    height: 359,
    child: AppCard(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const AppChip(
            label: 'RECORDING',
            color: AppColors.destructive,
            leadingAsset: AppAssets.recordDot,
          ),
          const SizedBox(height: AppSpacing.s8),
          Text(
            '00:14:23',
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
              color: AppColors.neutral50,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: AppSpacing.s16),
          Image.asset(AppAssets.recordingOrb, width: 155, height: 155),
        ],
      ),
    ),
  );
}
