import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// Logo mark with the "Mind Note" name below it.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      SvgPicture.asset(
        AppAssets.logoMark,
        width: 70,
        height: 70,
        semanticsLabel: 'Mind Note logo',
      ),
      const SizedBox(height: AppSpacing.s12),
      Text('Mind Note', style: Theme.of(context).textTheme.headlineMedium),
    ],
  );
}
