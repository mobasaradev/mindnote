import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';

/// Thin rounded progress bar (kit "Slider", read-only). [value] is 0 to 1.
class AppProgressBar extends StatelessWidget {
  const AppProgressBar({required this.value, super.key})
    : assert(value >= 0 && value <= 1, 'value must be between 0 and 1');

  final double value;

  @override
  Widget build(BuildContext context) => Semantics(
    value: '${(value * 100).round()}%',
    child: ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: SizedBox(
          height: 10,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const ColoredBox(color: AppColors.neutral10),
              Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: value,
                  heightFactor: 1,
                  child: const ColoredBox(color: AppColors.brand50),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
