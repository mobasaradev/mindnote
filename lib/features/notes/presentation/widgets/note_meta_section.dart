import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// Small gray heading with an edit pencil, and [child] below it. Used for the
/// category and tags at the bottom of a note.
class NoteMetaSection extends StatelessWidget {
  const NoteMetaSection({
    required this.title,
    required this.editLabel,
    required this.onEdit,
    required this.child,
    super.key,
  });

  final String title;

  /// Accessibility label of the pencil, e.g. "Edit category".
  final String editLabel;
  final VoidCallback onEdit;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: AppColors.neutral40,
              fontWeight: FontWeight.w600,
            ),
          ),
          InkResponse(
            onTap: onEdit,
            radius: 24,
            child: SvgPicture.asset(
              AppAssets.pencilEdit,
              width: 24,
              height: 24,
              semanticsLabel: editLabel,
            ),
          ),
        ],
      ),
      const SizedBox(height: AppSpacing.s8),
      child,
    ],
  );
}
