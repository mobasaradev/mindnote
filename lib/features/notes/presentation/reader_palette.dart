import 'dart:ui';

import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/features/notes/domain/reader_settings.dart';

/// Colors of the transcript reader for one [ReaderTheme].
final class ReaderPalette {
  const ReaderPalette({
    required this.headerBackground,
    required this.headerBorder,
    required this.contentBackground,
    required this.title,
    required this.speaker,
    required this.body,
    required this.scrollbar,
  });

  final Color headerBackground;
  final Color headerBorder;
  final Color contentBackground;
  final Color title;
  final Color speaker;
  final Color body;
  final Color scrollbar;
}

extension ReaderThemePalette on ReaderTheme {
  ReaderPalette get palette => switch (this) {
    ReaderTheme.light => const ReaderPalette(
      headerBackground: AppColors.white,
      headerBorder: AppColors.neutral10,
      contentBackground: AppColors.screenBackground,
      title: AppColors.neutral70,
      speaker: AppColors.neutral40,
      body: AppColors.neutral60,
      scrollbar: AppColors.neutral20,
    ),
    ReaderTheme.sepia => const ReaderPalette(
      headerBackground: AppColors.sepiaHeader,
      headerBorder: AppColors.sepiaBorder,
      contentBackground: AppColors.sepiaPaper,
      title: AppColors.neutral70,
      speaker: AppColors.sepiaMuted,
      body: AppColors.sepiaText,
      scrollbar: AppColors.sepiaScrollbar,
    ),
  };
}
