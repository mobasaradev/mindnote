import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';
import 'package:mindnote/features/welcome/presentation/welcome_step.dart';

/// Title, subtitle and call-to-action at the bottom of the welcome flow. The
/// text cross-fades when [step] changes; the panel fades to white at its edge.
class WelcomeBottomPanel extends StatelessWidget {
  const WelcomeBottomPanel({
    required this.step,
    required this.onContinue,
    super.key,
  });

  final WelcomeStep step;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x00FFFFFF), AppColors.white],
          stops: [0.0023, 0.6659],
        ),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: AppSpacing.s16),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenPadding,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                layoutBuilder: (current, previous) => Stack(
                  alignment: Alignment.topLeft,
                  children: [...previous, ?current],
                ),
                child: Padding(
                  key: ValueKey(step),
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.s32),
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(
                            step.title,
                            style: textTheme.headlineSmall!.copyWith(
                              color: AppColors.brand50,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.s8),
                        Text(
                          step.subtitle,
                          style: textTheme.titleMedium!.copyWith(
                            color: AppColors.neutral40,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: SizedBox(
                  width: double.infinity,
                  child: AppPrimaryButton(
                    label: step.buttonLabel,
                    onPressed: onContinue,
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
