import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_radius.dart';

/// 12px label chip (10x6 padding) used for the category and tags. With a
/// [trailingAsset] and [onTap] it works as an add/remove button.
class NoteLabelChip extends StatelessWidget {
  const NoteLabelChip({
    required this.label,
    required this.color,
    required this.background,
    this.trailingAsset,
    this.onTap,
    super.key,
  });

  final String label;
  final Color color;
  final Color background;
  final String? trailingAsset;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.xs);
    return Semantics(
      button: onTap != null,
      label: label,
      child: Material(
        color: background,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: ExcludeSemantics(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (trailingAsset != null) ...[
                    const SizedBox(width: 6),
                    SvgPicture.asset(trailingAsset!, width: 16, height: 16),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
