import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_backdrop.dart';
import 'package:mindnote/features/splash/presentation/widgets/splash_loader.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: AppBackdrop(
        background: Stack(
          fit: StackFit.expand,
          children: [
            ExcludeSemantics(
              child: Image.asset(AppAssets.splashBackground, fit: BoxFit.cover),
            ),
            ColoredBox(
              color: AppColors.screenBackground.withValues(alpha: 0.95),
            ),
          ],
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        AppAssets.logoMark,
                        width: 70,
                        height: 70,
                        semanticsLabel: 'Mind Note logo',
                      ),
                      const SizedBox(height: AppSpacing.s12),
                      Text('Mind Note', style: textTheme.headlineMedium),
                    ],
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.s32),
                child: SplashLoader(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
