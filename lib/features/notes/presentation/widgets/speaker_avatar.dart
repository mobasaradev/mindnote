import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';

/// 32px circle with a speaker's initials. The first speaker is orange, the
/// others gray.
class SpeakerAvatar extends StatelessWidget {
  const SpeakerAvatar({
    required this.initials,
    required this.isPrimary,
    super.key,
  });

  final String initials;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    final color = isPrimary ? AppColors.speakerOrange : AppColors.neutral60;
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isPrimary
            ? AppColors.speakerOrange.withValues(alpha: 0.1)
            : AppColors.neutral20.withValues(alpha: 0.6),
      ),
      child: SizedBox.square(
        dimension: 32,
        child: Center(
          child: Text(
            initials,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
