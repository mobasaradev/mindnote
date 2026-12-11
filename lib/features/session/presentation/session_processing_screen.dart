import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/features/session/presentation/widgets/processing_progress.dart';

/// "Processing your session". UI only: the progress and recording details are
/// fixed samples.
class SessionProcessingScreen extends StatelessWidget {
  const SessionProcessingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenPadding,
                    vertical: AppSpacing.s24,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: SvgPicture.asset(
                          AppAssets.processingSparkles,
                          width: 80,
                          height: 80,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s4),
                      Semantics(
                        header: true,
                        child: Text(
                          'Processing your session...',
                          textAlign: TextAlign.center,
                          style: textTheme.titleMedium!.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s4),
                      Text(
                        'This usually takes less than a minute. We’ll notify '
                        'you when your note is ready.',
                        textAlign: TextAlign.center,
                        style: textTheme.bodyLarge!.copyWith(
                          color: AppColors.neutral50,
                        ),
                      ),
                      const SizedBox(height: 36),
                      // TODO(recording): drive from the real processing job.
                      const ProcessingProgress(
                        step: 'Organizing action items...',
                        stage: 'ANALYZING AUDIO',
                        progress: 0.5,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                0,
                AppSpacing.screenPadding,
                AppSpacing.s24,
              ),
              child: Text(
                'Recorded at 10:42 AM • 45 mins duration',
                textAlign: TextAlign.center,
                style: textTheme.labelLarge!.copyWith(
                  color: AppColors.neutral30,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
