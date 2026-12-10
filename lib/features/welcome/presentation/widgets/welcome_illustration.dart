import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/features/welcome/presentation/welcome_step.dart';
import 'package:mindnote/features/welcome/presentation/widgets/ai_summary_illustration.dart';
import 'package:mindnote/features/welcome/presentation/widgets/assistant_illustration.dart';
import 'package:mindnote/features/welcome/presentation/widgets/recording_illustration.dart';
import 'package:mindnote/features/welcome/presentation/widgets/tasks_illustration.dart';

/// The decorative illustration for a welcome [step], centered and scaled down
/// if the screen is too short to fit it.
class WelcomeIllustration extends StatelessWidget {
  const WelcomeIllustration({required this.step, super.key});

  final WelcomeStep step;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenPadding,
        vertical: AppSpacing.s24,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) => Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(
              width: constraints.maxWidth,
              child: Center(
                child: switch (step) {
                  WelcomeStep.capture => const RecordingIllustration(),
                  WelcomeStep.insights => const AiSummaryIllustration(),
                  WelcomeStep.tasks => const TasksIllustration(),
                  WelcomeStep.assistant => const AssistantIllustration(),
                },
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
