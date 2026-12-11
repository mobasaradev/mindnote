import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_outline_button.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';
import 'package:mindnote/core/widgets/app_text_field.dart';
import 'package:mindnote/features/auth/presentation/widgets/auth_footer.dart';
import 'package:mindnote/features/auth/presentation/widgets/auth_form_page.dart';
import 'package:mindnote/features/auth/presentation/widgets/auth_header.dart';
import 'package:mindnote/features/auth/presentation/widgets/or_divider.dart';

/// Account creation. UI only: no account is created. Sign Up only moves on to
/// the "setting up" screen.
class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) => AuthFormPage(
    children: [
      const AuthHeader(
        title: 'Sign Up',
        subtitle: 'Let’s create your account.',
      ),
      const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            label: 'Email Address',
            hint: 'Your email address',
            leadingAsset: AppAssets.mailField,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
          ),
          SizedBox(height: 24),
          AppTextField(
            label: 'Password',
            hint: 'Password',
            leadingAsset: AppAssets.lock,
            trailingAsset: AppAssets.eye,
            obscureText: true,
            textInputAction: TextInputAction.done,
          ),
        ],
      ),
      AppPrimaryButton(
        label: 'Sign Up',
        leadingAsset: AppAssets.tick,
        showArrow: false,
        // TODO(auth): replace with real account creation.
        onPressed: () => context.go(AppRoutes.authLoading),
      ),
      AuthFooter(
        prompt: 'Already have an account?',
        actionLabel: 'Sign In',
        onAction: () => context.pushReplacement(AppRoutes.loginEmail),
      ),
      const OrDivider(),
      const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppOutlineButton(
            label: 'Continue with Google',
            leadingAsset: AppAssets.google,
            onPressed: null,
          ),
          SizedBox(height: AppSpacing.s8),
          AppOutlineButton(
            label: 'Continue with Apple',
            leadingAsset: AppAssets.apple,
            onPressed: null,
          ),
        ],
      ),
    ],
  );
}
