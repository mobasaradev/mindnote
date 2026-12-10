import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/widgets/app_backdrop.dart';
import 'package:mindnote/features/welcome/presentation/controllers/onboarding_controller.dart';
import 'package:mindnote/features/welcome/presentation/welcome_step.dart';
import 'package:mindnote/features/welcome/presentation/widgets/welcome_bottom_panel.dart';
import 'package:mindnote/features/welcome/presentation/widgets/welcome_illustration.dart';
import 'package:mindnote/features/welcome/presentation/widgets/welcome_top_bar.dart';

/// Four-page welcome flow. Finishing or skipping marks onboarding complete;
/// the router then leaves this screen.
class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  static const _steps = WelcomeStep.values;

  final PageController _pageController = PageController();
  int _index = 0;

  WelcomeStep get _step => _steps[_index];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _finish() => ref.read(onboardingControllerProvider.notifier).complete();

  void _next() {
    if (_step.isLast) {
      _finish();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: AppBackdrop(
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            WelcomeTopBar(showSkip: !_step.isLast, onSkip: _finish),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _steps.length,
                onPageChanged: (index) => setState(() => _index = index),
                itemBuilder: (context, index) =>
                    WelcomeIllustration(step: _steps[index]),
              ),
            ),
            WelcomeBottomPanel(step: _step, onContinue: _next),
          ],
        ),
      ),
    ),
  );
}
