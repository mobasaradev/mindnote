import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_chip.dart';
import 'package:mindnote/features/session/presentation/widgets/pause_button.dart';
import 'package:mindnote/features/session/presentation/widgets/paused_dialog.dart';
import 'package:mindnote/features/session/presentation/widgets/recording_orb.dart';

/// A recording in progress. UI only: nothing is recorded and the time is a
/// fixed sample. Pause opens a dialog; ending the session moves on to
/// processing.
class SessionLiveScreen extends StatelessWidget {
  const SessionLiveScreen({super.key});

  Future<void> _pause(BuildContext context) async {
    final choice = await showPausedDialog(context);
    if (choice == PausedChoice.endSession && context.mounted) {
      // TODO(recording): stop the recorder and hand the audio to processing.
      context.pushReplacement(AppRoutes.sessionProcessing);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.white,
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(
          left: AppSpacing.screenPadding,
          right: AppSpacing.screenPadding,
          top: AppSpacing.s24,
          bottom: AppSpacing.s48,
        ),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppChip(
                label: 'RECORDING',
                color: AppColors.destructive,
                leadingAsset: AppAssets.recordDot,
              ),
              const SizedBox(height: AppSpacing.s8),
              // TODO(recording): drive from the real elapsed time.
              Text(
                '00:14:23',
                style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 96),
              const RecordingOrb(),
              const SizedBox(height: 96),
              PauseButton(onPressed: () => _pause(context)),
            ],
          ),
        ),
      ),
    ),
  );
}
