import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_card.dart';
import 'package:mindnote/features/welcome/presentation/widgets/illustration_card_header.dart';
import 'package:mindnote/features/welcome/presentation/widgets/skeleton_bullet_row.dart';

/// Welcome page 2: an AI-generated summary card.
class AiSummaryIllustration extends StatelessWidget {
  const AiSummaryIllustration({super.key});

  @override
  Widget build(BuildContext context) => const AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IllustrationCardHeader(title: 'AI Summary'),
        SizedBox(height: AppSpacing.s16),
        SkeletonBulletRow(lineWidthFactors: [1, 0.817]),
        SizedBox(height: AppSpacing.s24),
        SkeletonBulletRow(lineWidthFactors: [1, 0.577]),
        SizedBox(height: AppSpacing.s24),
        SkeletonBulletRow(lineWidthFactors: [0.85]),
      ],
    ),
  );
}
