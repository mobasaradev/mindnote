import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_logo.dart';
import 'package:mindnote/core/widgets/app_outline_button.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';

/// Sign-in options. UI only: Google and Apple are not wired up yet.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                AppSpacing.s32,
                AppSpacing.screenPadding,
                AppSpacing.s16,
              ),
              // Logo floats in the free space; buttons stay at the bottom.
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox.shrink(),
                  const AppLogo(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const AppPrimaryButton(
                        label: 'Continue with Google',
                        onPressed: null,
                        showArrow: false,
                      ),
                      const SizedBox(height: AppSpacing.s16),
                      const AppPrimaryButton(
                        label: 'Continue with Apple',
                        onPressed: null,
                        showArrow: false,
                      ),
                      const SizedBox(height: AppSpacing.s16),
                      AppOutlineButton(
                        label: 'Continue with Email',
                        onPressed: () => context.push(AppRoutes.loginEmail),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
