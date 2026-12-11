import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_shadows.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';

/// What the user chose in the paused dialog.
enum PausedChoice { resume, endSession }

/// Shows the "Recording Paused" dialog. Resolves to the choice, or null if it
/// was dismissed.
Future<PausedChoice?> showPausedDialog(BuildContext context) =>
    showDialog<PausedChoice>(
      context: context,
      barrierColor: AppColors.scrim,
      builder: (_) => const PausedDialog(),
    );

/// Dialog shown while a recording is paused: Resume or End Session.
class PausedDialog extends StatelessWidget {
  const PausedDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 29),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: AppColors.neutral10),
          boxShadow: AppShadows.dialog,
        ),
        child: Padding(
          padding: const EdgeInsets.all(21),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(
                  'Recording Paused',
                  style: textTheme.titleSmall!.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.s4),
              Text(
                'Would you like to continue or end the session?',
                style: textTheme.bodyLarge,
              ),
              const SizedBox(height: 28),
              AppPrimaryButton(
                label: 'Resume',
                compact: true,
                showArrow: false,
                onPressed: () => Navigator.of(context).pop(PausedChoice.resume),
              ),
              const SizedBox(height: AppSpacing.s16),
              InkWell(
                onTap: () => Navigator.of(context).pop(PausedChoice.endSession),
                child: Text(
                  'End Session',
                  textAlign: TextAlign.center,
                  style: textTheme.labelLarge!.copyWith(
                    color: AppColors.destructiveStrong,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
