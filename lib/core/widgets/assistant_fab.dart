import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_shadows.dart';

/// Round AI-assistant button that sits on top of the bottom bar. Use it as a
/// `Scaffold.floatingActionButton` with `FloatingActionButtonLocation.centerDocked`.
class AssistantFab extends StatelessWidget {
  const AssistantFab({this.onPressed, super.key});

  /// Null leaves the button inert (assistant not built yet).
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: 'AI assistant',
    child: DecoratedBox(
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.assistantGradient,
        boxShadow: AppShadows.assistant,
      ),
      child: Material(
        type: MaterialType.transparency,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox.square(
            dimension: 70,
            child: Center(
              child: SvgPicture.asset(
                AppAssets.assistant,
                width: 32,
                height: 32,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
