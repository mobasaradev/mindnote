import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/features/notes/domain/note_category.dart';

/// How each category looks: accent color, icon tile tint and icon.
extension NoteCategoryStyle on NoteCategory {
  Color get color => switch (this) {
    NoteCategory.work => AppColors.additional3,
    NoteCategory.university => AppColors.additional1,
    NoteCategory.ideas => AppColors.additional2,
    NoteCategory.personal => AppColors.additional4,
  };

  /// Background of the category icon tile.
  Color get tint => switch (this) {
    NoteCategory.work => const Color(0x1A135BEC),
    NoteCategory.university => const Color(0x1FFA7A18),
    NoteCategory.ideas => const Color(0x33F1BF2B),
    NoteCategory.personal => const Color(0x1AC319E1),
  };

  String get iconAsset => switch (this) {
    NoteCategory.work => AppAssets.categoryWork,
    NoteCategory.university => AppAssets.categoryUniversity,
    NoteCategory.ideas => AppAssets.categoryIdeas,
    NoteCategory.personal => AppAssets.categoryPersonal,
  };
}
