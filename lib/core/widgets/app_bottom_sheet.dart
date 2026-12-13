import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// Opens [builder] as a kit bottom sheet (white, 32px top corners, dimmed
/// background). Build the content with [AppSheetFrame].
Future<T?> showAppBottomSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  backgroundColor: AppColors.white,
  barrierColor: AppColors.scrim,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.sheet)),
  ),
  builder: builder,
);

/// Sheet layout: drag handle, top bar (back arrow, centered [title], optional
/// [actionLabel]) and padded [child]. The keyboard pushes the sheet up.
class AppSheetFrame extends StatelessWidget {
  const AppSheetFrame({
    required this.title,
    required this.child,
    this.actionLabel,
    this.onAction,
    this.backLabel = 'Back',
    super.key,
  });

  final String title;
  final Widget child;

  /// Text button at the right of the top bar, e.g. "Save".
  final String? actionLabel;
  final VoidCallback? onAction;
  final String backLabel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AnimatedPadding(
      duration: const Duration(milliseconds: 100),
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 12),
                width: 64,
                height: 5,
                decoration: BoxDecoration(
                  color: AppColors.neutral10,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
            ),
            SizedBox(
              height: 48,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: InkResponse(
                          onTap: () => Navigator.of(context).pop(),
                          radius: 24,
                          child: SvgPicture.asset(
                            AppAssets.arrowLeft,
                            width: 24,
                            height: 24,
                            semanticsLabel: backLabel,
                          ),
                        ),
                      ),
                    ),
                    Text(
                      title,
                      style: textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: actionLabel == null
                            ? null
                            : InkWell(
                                onTap: onAction,
                                child: Text(
                                  actionLabel!,
                                  style: textTheme.bodyLarge!.copyWith(
                                    color: AppColors.brand50,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                AppSpacing.s16,
                AppSpacing.screenPadding,
                AppSpacing.s24,
              ),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}
